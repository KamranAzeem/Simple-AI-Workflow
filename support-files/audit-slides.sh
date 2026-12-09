#!/usr/bin/env bash
# Audit every slide for overflow, clipping, text size, image overlap, and SVG diagram labels.
# Usage: [AUDIT_ROOT=dir] [AUDIT_PAGE=relpath] [AUDIT_METRICS_FILE=json] [AUDIT_METRICS_OUT=json] bash support-files/audit-slides.sh
set -u
export LC_ALL=C

ROOT="${AUDIT_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
PAGE="${AUDIT_PAGE:-docs/slides/simple-ai-workflow-slides.html}"
PORT="${PORT:-0}"
CHROME="${CHROME:-google-chrome}"
RAW_JSON_TMP=""
PORT_FILE=""

cleanup() {
    if [ -n "${SERVER_PID:-}" ]; then
        kill "$SERVER_PID" 2>/dev/null || true
    fi
    if [ -n "$RAW_JSON_TMP" ]; then
        rm -f "$RAW_JSON_TMP"
    fi
    if [ -n "$PORT_FILE" ]; then
        rm -f "$PORT_FILE"
    fi
}
trap cleanup EXIT

if [ -n "${AUDIT_METRICS_FILE:-}" ]; then
    if [ ! -f "$AUDIT_METRICS_FILE" ]; then
        echo "Missing metrics file: $AUDIT_METRICS_FILE" >&2
        exit 1
    fi
    METRICS_SOURCE="$AUDIT_METRICS_FILE"
else
    if ! command -v "$CHROME" >/dev/null 2>&1; then
        echo "Missing browser: $CHROME" >&2
        exit 1
    fi

    PORT_FILE="$(mktemp)"
    rm -f "$PORT_FILE"
    python3 - "$ROOT" "$PORT" "$PORT_FILE" <<'PY' >/dev/null 2>&1 &
import functools, http.server, os, socketserver, sys
root, port, port_file = sys.argv[1], int(sys.argv[2]), sys.argv[3]
class QuietHandler(http.server.SimpleHTTPRequestHandler):
    def log_message(self, format, *args):
        pass
class LocalTCPServer(socketserver.TCPServer):
    allow_reuse_address = True
handler = functools.partial(QuietHandler, directory=root)
with LocalTCPServer(("127.0.0.1", port), handler) as httpd:
    tmp = port_file + ".tmp"
    with open(tmp, "w", encoding="utf-8") as fh:
        fh.write(str(httpd.server_address[1]))
    os.replace(tmp, port_file)
    httpd.serve_forever()
PY
    SERVER_PID=$!

    BOUND_PORT=""
    for _ in $(seq 1 50); do
        if [ -s "$PORT_FILE" ]; then
            BOUND_PORT="$(cat "$PORT_FILE")"
            break
        fi
        if ! kill -0 "$SERVER_PID" 2>/dev/null; then
            echo "Preview server failed to bind port $PORT" >&2
            exit 1
        fi
        sleep 0.1
    done
    if [ -z "$BOUND_PORT" ] || ! kill -0 "$SERVER_PID" 2>/dev/null; then
        echo "Preview server did not start on port $PORT" >&2
        exit 1
    fi

    ready=0
    for _ in $(seq 1 30); do
        if kill -0 "$SERVER_PID" 2>/dev/null && curl -fsS "http://127.0.0.1:$BOUND_PORT/$PAGE" >/dev/null 2>&1; then
            ready=1
            break
        fi
        sleep 0.2
    done
    if [ "$ready" -ne 1 ]; then
        echo "Preview server did not serve $PAGE on port $BOUND_PORT" >&2
        exit 1
    fi

    chrome_extra=()
    if [ -n "${AUDIT_CHROME_ARGS:-}" ]; then
        mapfile -d '' -t chrome_extra < <(python3 -c '
import os, re, shlex, sys
s = os.environ.get("AUDIT_CHROME_ARGS", "").strip()
if not s:
    sys.exit(0)
if "\"" in s or "\x27" in s:
    args = shlex.split(s)
else:
    args = [a for a in re.split(r"\s+(?=--)", s) if a]
sys.stdout.buffer.write(b"\0".join(a.encode("utf-8") for a in args) + b"\0")
')
    fi

    DUMP_TMP="$(mktemp)"
    "$CHROME" --headless=new --disable-gpu --no-sandbox --hide-scrollbars \
        --disable-dev-shm-usage --window-size=1920,1080 --virtual-time-budget=25000 \
        "${chrome_extra[@]}" --dump-dom \
        "http://127.0.0.1:$BOUND_PORT/$PAGE?audit=1" \
        >"$DUMP_TMP" 2>/dev/null

    RAW_JSON_TMP="$(mktemp)"
    if ! python3 - "$DUMP_TMP" "$RAW_JSON_TMP" <<'PY'
import html, re, sys
raw = open(sys.argv[1], encoding='utf-8', errors='replace').read()
m = re.search(r'<pre id="audit">(.*?)</pre>', raw, re.S)
if not m:
    print('audit: no metrics found; the page did not finish the audit', file=sys.stderr)
    sys.exit(1)
open(sys.argv[2], 'w', encoding='utf-8').write(html.unescape(m.group(1)))
PY
    then
        rm -f "$DUMP_TMP"
        exit 1
    fi
    rm -f "$DUMP_TMP"
    if [ -n "${AUDIT_METRICS_OUT:-}" ]; then
        cp "$RAW_JSON_TMP" "$AUDIT_METRICS_OUT"
    fi
    METRICS_SOURCE="$RAW_JSON_TMP"
fi

python3 - "$METRICS_SOURCE" <<'PY'
import json
import sys

try:
    data = json.load(open(sys.argv[1], encoding='utf-8'))
except Exception as exc:
    print(f'audit: invalid metrics JSON: {exc}', file=sys.stderr)
    sys.exit(1)

if not isinstance(data, dict) or 'rows' not in data:
    print('audit: missing rows in metrics JSON', file=sys.stderr)
    sys.exit(1)

rows = data.get('rows') or []
expected = data.get('expected')
expected_svg = data.get('expectedSvg')
if not isinstance(expected, int) or len(rows) != expected:
    print(f'audit: incomplete slide count {len(rows)} != expected {expected}', file=sys.stderr)
    sys.exit(1)
measured_svg = sum(len(r.get('svgs') or []) for r in rows)
if not isinstance(expected_svg, int) or measured_svg != expected_svg:
    print(f'audit: incomplete svg count {measured_svg} != expected {expected_svg}', file=sys.stderr)
    sys.exit(1)

body = data.get('body')
measure_errors = 0
if not isinstance(body, (int, float)) or body <= 0:
    measure_errors += 1
    print(f'slide 00: measure-errors invalid body={body}')
    body = 38.4

floor = 0.95 * body
if data.get('manifestInvalid'):
    measure_errors += 1
    print('slide 00: measure-errors manifest invalid')

for err in data.get('measureErrors') or []:
    measure_errors += 1
    print(f"slide {int(err.get('slide', 0)):02d}: measure-errors {err.get('kind')} {err.get('detail', '')}")

overflow = 0
text_below_body = 0
text_overlap = 0
labels_below_floor = 0
labels_out_of_frame = 0
labels_overlapping = 0
legacy_exempt = 0

def box_overlap(a, b):
    ow = min(a[2], b[2]) - max(a[0], b[0])
    oh = min(a[3], b[3]) - max(a[1], b[1])
    return ow * oh if ow > 0 and oh > 0 else 0.0

for row in rows:
    snum = int(row['slide'])
    over = row.get('over') or []
    clipped = row.get('clipped') or []
    if row['sh'] > row['limit'] or over or clipped:
        overflow += 1
        print(f"slide {snum:02d}: overflow {row['sh']}>{row['limit']} out={over[:4]} clipped={clipped[:4]}")

    min_text = row.get('minText')
    transformed = row.get('transformed') or []
    if (min_text is not None and min_text < body - 0.01) or transformed:
        text_below_body += 1
        print(f"slide {snum:02d}: text-below-body min={min_text} body={body} target={row.get('minTextTarget', '')} transformed={transformed[:4]}")

    t_over = row.get('textOverlap') or []
    if t_over:
        text_overlap += 1
        print(f"slide {snum:02d}: text-overlap areas={t_over[:4]}")

    for svg in row.get('svgs') or []:
        st = svg.get('status')
        name = svg.get('name', '?')
        if st not in ('source', 'legacy'):
            measure_errors += 1
            print(f"slide {snum:02d}: measure-errors svg={name} status={st}")
            continue
        runs = svg.get('runs') or []
        sizes = [r['size'] for r in runs]
        below = bool(sizes) and min(sizes) < floor - 0.01
        w, h = float(svg.get('w', 0)), float(svg.get('h', 0))
        out_frame = False
        shrunk = []
        for r in runs:
            rect = r['rect']
            if rect['left'] < -1 or rect['top'] < -1 or rect['right'] > w + 1 or rect['bottom'] > h + 1:
                out_frame = True
            for cl in r.get('clips') or []:
                if rect['left'] < cl['left'] - 1 or rect['top'] < cl['top'] - 1 or rect['right'] > cl['right'] + 1 or rect['bottom'] > cl['bottom'] + 1:
                    out_frame = True
            dy = 0.10 * (rect['bottom'] - rect['top'])
            shrunk.append((rect['left'], rect['top'] + dy, rect['right'], rect['bottom'] - dy))
        overlap = False
        for i in range(len(shrunk)):
            for j in range(i + 1, len(shrunk)):
                if box_overlap(shrunk[i], shrunk[j]) > 4.0:
                    overlap = True
                    break
            if overlap:
                break
        if st == 'source':
            if below:
                labels_below_floor += 1
                print(f"slide {snum:02d}: labels-below-floor svg={name} min={min(sizes):.2f}<{floor:.2f}")
            if out_frame:
                labels_out_of_frame += 1
                print(f"slide {snum:02d}: labels-out-of-frame svg={name}")
            if overlap:
                labels_overlapping += 1
                print(f"slide {snum:02d}: labels-overlapping svg={name}")
        else:
            legacy_exempt += int(below) + int(out_frame) + int(overlap)

print(
    f"audited {len(rows)} slides; svg-slides {measured_svg}; overflow {overflow}; "
    f"text-below-body {text_below_body}; text-overlap {text_overlap}; "
    f"labels-below-floor {labels_below_floor}; labels-out-of-frame {labels_out_of_frame}; "
    f"labels-overlapping {labels_overlapping}; measure-errors {measure_errors}; "
    f"legacy-exempt {legacy_exempt}"
)
bad = overflow + text_below_body + text_overlap + labels_below_floor + labels_out_of_frame + labels_overlapping + measure_errors
sys.exit(1 if bad > 0 else 0)
PY
