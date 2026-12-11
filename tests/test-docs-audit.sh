#!/bin/bash
# Slide audit fixture: diagram manifest and source SVGs, the HTML deck build, and the
# slide audit judge and browser collector cases. Docs prose is not pinned here.
# Usage: ./tests/test-docs-audit.sh
# Exit 0 when every assertion passes, 1 otherwise.

set -u
export LC_ALL=C

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DECK="$ROOT/docs/simple-ai-workflow-slides.md"
PREVIEW="$ROOT/docs/slides/simple-ai-workflow-slides.html"
RENDER="$ROOT/support-files/render-slides-preview.sh"

fail=0

pass() { printf 'PASS %s\n' "$1"; }

fail_case() { printf 'FAIL %s\n' "$1"; fail=1; }

present() {
    local file="$1" needle="$2" label="$3"
    if [ -f "$file" ] && grep -qF -- "$needle" "$file"; then
        pass "$label"
    else
        fail_case "$label"
    fi
}

source_svg_problem() {
    python3 - "$1" <<'PY'
import re, sys
svg = open(sys.argv[1], encoding='utf-8').read()
vb = re.search(r'viewBox="[\d.]+\s+[\d.]+\s+([\d.]+)\s+([\d.]+)"', svg)
if not vb:
    print("missing viewBox")
    sys.exit(1)
w, h = float(vb.group(1)), float(vb.group(2))
if w <= 0 or h <= 0:
    print("invalid viewBox")
    sys.exit(1)
scale = min(1.0, 1472.0 / w, 756.0 / h)
min_units = 36.48 / scale
raw_sizes = re.findall(r'font-size\s*:\s*([\d.]+)(?:px)?|font-size\s*=\s*"([\d.]+)(?:px)?"', svg)
sizes = [float(a or b) for a, b in raw_sizes]
if not sizes or min(sizes) + 0.01 < min_units:
    print(f"font below floor: min={min(sizes) if sizes else 'none'} < {min_units:.2f}")
    sys.exit(1)
stripped = re.sub(r'<(marker|defs)\b.*?</\1>', '', svg, flags=re.S)
for p in re.findall(r'<path\b[^>]*>', stripped):
    if re.search(r'\sd="[^"]*[CcQqSsTtAa]', p):
        print("curved path in source SVG")
        sys.exit(1)
if re.search(r'<(image|foreignObject)\b', svg):
    print("embedded image or foreignObject in source SVG")
    sys.exit(1)
for href in re.findall(r'(?:xlink:)?href="([^"]+)"', svg):
    if not href.startswith('#'):
        print(f"external href in source SVG: {href}")
        sys.exit(1)
sys.exit(0)
PY
}

MANIFEST="$ROOT/docs/slides/diagrams/manifest.tsv"
if [ ! -f "$MANIFEST" ]; then
    fail_case "diagram manifest is missing"
else
    pass "diagram manifest exists"
fi
while IFS='|' read -r name status source _reason; do
    case "$name" in
        ''|'#'*) continue ;;
    esac
    out="$ROOT/docs/slides/diagrams/$name.svg"
    if [ ! -f "$out" ]; then
        fail_case "diagram output missing: $name"
    fi
    if [ "$status" = "source" ]; then
        src="$ROOT/docs/slides/diagrams/src/$source"
        if [ ! -f "$src" ]; then
            fail_case "diagram source missing: $source"
        fi
        if source_svg_problem "$out" >/dev/null 2>&1; then
            pass "source diagram passes static pre-filter: $name"
        else
            fail_case "source diagram fails static pre-filter: $name"
        fi
    elif [ "$status" = "legacy" ]; then
        fail_case "legacy diagram not allowed in manifest: $name"
    else
        fail_case "unknown diagram status: $name"
    fi
done < "$MANIFEST"

while IFS= read -r ref; do
    name="$(basename "$ref" .svg)"
    if ! grep -qE "^$name\|" "$MANIFEST"; then
        fail_case "diagram reference not in the manifest: $name"
    fi
done < <(grep -oE 'slides/diagrams/[a-z0-9-]+\.svg' "$DECK" | sort -u)

while IFS= read -r asset; do
    if [ -f "$ROOT/docs/$asset" ]; then
        pass "slide asset exists: $asset"
    else
        fail_case "slide asset missing: $asset"
    fi
done < <(grep -oE 'slides/(assets|diagrams)/[a-zA-Z0-9._/-]+' "$DECK" | sort -u)

present "$ROOT/support-files/build-slides-html.sh" "docs/slides/simple-ai-workflow-slides.html" "the build script targets docs/slides/simple-ai-workflow-slides.html"
present "$RENDER" "PORT=\"\${PORT:-8765}\"" "the renderer defaults to the confirmed port"
present "$RENDER" "google-chrome" "renderer uses Google Chrome"
present "$RENDER" "docs/slides/simple-ai-workflow-slides.html" "renderer uses the HTML deck"
present "$ROOT/support-files/slides-html.template.html" "--body-size: 2.4rem" "the template defines --body-size: 2.4rem"
if grep -qE '[0-9]vh' "$ROOT/support-files/slides-html.template.html"; then
    fail_case "the template uses no vh units"
else
    pass "the template uses no vh units"
fi
present "$ROOT/support-files/slides-html.template.html" "photo-slide" "the template defines photo-slide layout"
present "$ROOT/support-files/slides-html.template.html" "two-image-slide" "the template defines two-image-slide layout"
present "$ROOT/support-files/slides-html.template.html" "diagram-slide" "the template defines diagram-slide layout"

present "$PREVIEW" "deck-source" "the HTML embeds the Markdown deck"
present "$PREVIEW" "section-slide" "the HTML styles the section dividers"
build_tmp="$(mktemp)"
if bash "$ROOT/support-files/build-slides-html.sh" "$build_tmp" >/dev/null 2>&1 && cmp -s "$build_tmp" "$PREVIEW"; then
    pass "the HTML deck matches a fresh build"
else
    fail_case "the HTML deck does not match a fresh build"
fi
rm -f "$build_tmp"

# --- Static source SVG pre-filter fixtures ---
static_tmp="$(mktemp -d)"
cat > "$static_tmp/low.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756"><text x="10" y="50" style="font-size:30px">small</text></svg>
SVG
if ! source_svg_problem "$static_tmp/low.svg" >/dev/null 2>&1; then
    pass "static fixture: source label below the floor is rejected"
else
    fail_case "static fixture: source label below the floor is rejected"
fi
cat > "$static_tmp/curved-conn.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756"><text x="10" y="50" font-size="40">ok</text><path class="connection" d="M 10 10 C 20 30 40 30 50 10"/></svg>
SVG
if ! source_svg_problem "$static_tmp/curved-conn.svg" >/dev/null 2>&1; then
    pass "static fixture: curved connector in a source diagram is rejected"
else
    fail_case "static fixture: curved connector in a source diagram is rejected"
fi
cat > "$static_tmp/curved-plain.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756"><text x="10" y="50" font-size="40">ok</text><path d="M 10 10 Q 30 40 50 10"/></svg>
SVG
if ! source_svg_problem "$static_tmp/curved-plain.svg" >/dev/null 2>&1; then
    pass "static fixture: classless curved path in a source diagram is rejected"
else
    fail_case "static fixture: classless curved path in a source diagram is rejected"
fi
rm -rf "$static_tmp"

# --- Audit judge deterministic cases (no browser or network) ---
judge_tmp="$(mktemp -d)"
if python3 - "$ROOT/support-files/audit-slides.sh" "$judge_tmp" <<'PY'
import copy, json, os, subprocess, sys

audit_sh, tmp = sys.argv[1], sys.argv[2]

def base_metrics():
    return {
        "expected": 1,
        "expectedSvg": 0,
        "body": 38.4,
        "scale": 1.0,
        "manifestInvalid": False,
        "measureErrors": [],
        "rows": [
            {
                "slide": 1,
                "sh": 600,
                "ch": 876,
                "limit": 876,
                "over": [],
                "clipped": [],
                "minText": 38.4,
                "minTextTarget": "p.",
                "transformed": [],
                "textOverlap": [],
                "images": [],
                "svgs": [],
            }
        ],
    }

def run_judge(name, data, want_rc, want_needle=None):
    p = os.path.join(tmp, "m.json")
    if data is None:
        raw = "not-json{"
    else:
        raw = json.dumps(data)
    open(p, "w", encoding="utf-8").write(raw)
    env = dict(os.environ, AUDIT_METRICS_FILE=p)
    proc = subprocess.run(["bash", audit_sh], env=env, capture_output=True, text=True)
    ok = proc.returncode == want_rc and (want_needle is None or want_needle in (proc.stdout + proc.stderr))
    print(("PASS " if ok else "FAIL ") + name)
    return ok

all_ok = True

# 1. clean
all_ok &= run_judge("gate judge: clean metrics exit 0", base_metrics(), 0, "overflow 0;")

# 2. overflow
d = base_metrics(); d["rows"][0]["sh"] = 900
all_ok &= run_judge("gate judge: overflow exits 1", d, 1, "overflow 1;")

# 3. clipped container
d = base_metrics(); d["rows"][0]["clipped"] = ["pre:400x500>400x200"]
all_ok &= run_judge("gate judge: clipped container exits 1", d, 1, "overflow 1;")

# 4. text 0.02 below body
d = base_metrics(); d["rows"][0]["minText"] = 38.38
all_ok &= run_judge("gate judge: text 0.02 below body exits 1", d, 1, "text-below-body 1;")

# 5. text at body
d = base_metrics(); d["rows"][0]["minText"] = 38.4
all_ok &= run_judge("gate judge: text at body exits 0", d, 0, "text-below-body 0;")

# 6. transformed text
d = base_metrics(); d["rows"][0]["transformed"] = ["p@p"]
all_ok &= run_judge("gate judge: transformed text exits 1", d, 1, "text-below-body 1;")

# 7. floor follows reported body (body=40 -> floor=38.0; label=37.0 fails!)
d = base_metrics(); d["body"] = 40.0; d["rows"][0]["minText"] = 40.0; d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "source", "w": 1472, "h": 756, "runs": [{"size": 37.0, "rect": {"left": 10, "top": 10, "right": 100, "bottom": 50}, "clips": []}]}]
all_ok &= run_judge("gate judge: floor follows the reported body", d, 1, "labels-below-floor 1;")

# 8. source label below floor
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "source", "w": 1472, "h": 756, "runs": [{"size": 36.4, "rect": {"left": 10, "top": 10, "right": 100, "bottom": 50}, "clips": []}]}]
all_ok &= run_judge("gate judge: source label below floor exits 1", d, 1, "labels-below-floor 1;")

# 9. source label at floor
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "source", "w": 1472, "h": 756, "runs": [{"size": 36.48, "rect": {"left": 10, "top": 10, "right": 100, "bottom": 50}, "clips": []}]}]
all_ok &= run_judge("gate judge: source label at floor exits 0", d, 0, "labels-below-floor 0;")

# 10. legacy status fails
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "legacy", "w": 1472, "h": 756, "runs": [{"size": 40.0, "rect": {"left": 10, "top": 10, "right": 100, "bottom": 50}, "clips": []}]}]
all_ok &= run_judge("gate judge: legacy status exits 1", d, 1, "measure-errors 1")

# 11. source label out of frame
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "source", "w": 1472, "h": 756, "runs": [{"size": 40.0, "rect": {"left": 10, "top": 10, "right": 1480, "bottom": 50}, "clips": []}]}]
all_ok &= run_judge("gate judge: source label out of frame exits 1", d, 1, "labels-out-of-frame 1;")

# 12. overlapping source labels (35% overlap -> after 10% top/bottom shrink, still overlaps)
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "source", "w": 1472, "h": 756, "runs": [
    {"size": 40.0, "rect": {"left": 10, "top": 10, "right": 200, "bottom": 56}, "clips": []},
    {"size": 40.0, "rect": {"left": 10, "top": 40, "right": 200, "bottom": 86}, "clips": []},
]}]
all_ok &= run_judge("gate judge: overlapping source labels exit 1", d, 1, "labels-overlapping 1;")

# 13. text overlapping an image
d = base_metrics(); d["rows"][0]["textOverlap"] = [24]
all_ok &= run_judge("gate judge: text overlapping an image exits 1", d, 1, "text-overlap 1;")

# 14. missing slide rows
d = base_metrics(); d["expected"] = 2
all_ok &= run_judge("gate judge: missing slide rows exit 1", d, 1, "incomplete slide count")

# 15. svg load error
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "error", "w": 1472, "h": 756, "runs": []}]
all_ok &= run_judge("gate judge: svg load error exits 1", d, 1, "measure-errors 1")

# 16. html image load error
d = base_metrics(); d["measureErrors"] = [{"slide": 1, "kind": "image-load", "detail": "bad.png"}]
all_ok &= run_judge("gate judge: html image load error exits 1", d, 1, "measure-errors 1")

# 17. font load error
d = base_metrics(); d["measureErrors"] = [{"slide": 1, "kind": "font-load", "detail": "BadFont"}]
all_ok &= run_judge("gate judge: font load error exits 1", d, 1, "measure-errors 1")

# 18. unknown or duplicate manifest row
d = base_metrics(); d["expectedSvg"] = 1
d["rows"][0]["svgs"] = [{"name": "x", "status": "unknown", "w": 1472, "h": 756, "runs": []}]
all_ok &= run_judge("gate judge: unknown or duplicate manifest row exits 1", d, 1, "measure-errors 1")

# 19. missing metrics
all_ok &= run_judge("gate judge: missing metrics exit 1", None, 1, "invalid metrics JSON")

sys.exit(0 if all_ok else 1)
PY
then
    :
else
    fail=1
fi
rm -rf "$judge_tmp"

# --- Offline browser collector cases (skipped only when Chrome is missing) ---
CHROME_BIN="${CHROME:-google-chrome}"
if ! command -v "$CHROME_BIN" >/dev/null 2>&1; then
    echo "SKIPPED gate browser cases: $CHROME_BIN is unavailable"
else
    fix_root="$(mktemp -d)"
    mkdir -p "$fix_root/docs/slides/assets" "$fix_root/docs/slides/diagrams" "$fix_root/docs/slides/vendor/theme"
    cp "$ROOT/docs/slides/assets/axe.jpg" "$fix_root/docs/slides/assets/axe.jpg"
    cp "$ROOT/tests/fixtures/slides-vendor/reveal.css" "$fix_root/docs/slides/vendor/"
    cp "$ROOT/tests/fixtures/slides-vendor/reveal.js" "$fix_root/docs/slides/vendor/"
    cp "$ROOT/tests/fixtures/slides-vendor/marked.min.js" "$fix_root/docs/slides/vendor/"
    grep -v 'fonts\.googleapis\.com' "$ROOT/tests/fixtures/slides-vendor/theme/simple.css" > "$fix_root/docs/slides/vendor/theme/simple.css"

    cat > "$fix_root/docs/slides/diagrams/manifest.tsv" <<'MAN'
# name|status|source|reason
ok|source|ok.d2|
leg|legacy||legacy fixture
nested-ok|source|nested-ok.d2|
xform|source|xform.d2|
nested-clip|source|nested-clip.d2|
collide|source|collide.d2|
badfont|source|badfont.d2|
badsvg|source|badsvg.d2|
MAN

    cat > "$fix_root/docs/slides/diagrams/ok.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <rect x="20" y="20" width="500" height="220" fill="#E6F5FA" stroke="#0090C1" stroke-width="3"/>
  <text x="40" y="80" font-family="Arial, sans-serif" font-size="40" fill="#2B3A42"><tspan x="40" dy="0">Line one here</tspan><tspan x="40" dy="48">Line two here</tspan></text>
  <path d="M 520 130 L 820 130" stroke="#0090C1" stroke-width="3"/>
</svg>
SVG
    cp "$fix_root/docs/slides/diagrams/ok.svg" "$fix_root/docs/slides/diagrams/leg.svg"

    cat > "$fix_root/docs/slides/diagrams/nested-ok.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <svg x="0" y="0" width="300" height="120" transform="translate(100 0)">
    <text x="10" y="65" font-family="Arial, sans-serif" font-size="40" fill="#2B3A42">Translated</text>
  </svg>
</svg>
SVG

    cat > "$fix_root/docs/slides/diagrams/xform.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <defs><path id="tp" d="M 40 380 L 400 380"/></defs>
  <svg x="0" y="0" width="1472" height="756" viewBox="0 0 2944 1512">
    <text x="40" y="100" font-family="Arial, sans-serif" font-size="60" fill="#2B3A42">NestedVB</text>
  </svg>
  <text x="40" y="200" font-family="Arial, sans-serif" font-size="40" transform="scale(10,0.1)" fill="#2B3A42">NonUnif</text>
  <text x="40" y="300" font-family="Arial, sans-serif" font-size="40" transform="matrix(1,0,1,0.01,0,0)" fill="#2B3A42">Shear</text>
  <text font-family="Arial, sans-serif" font-size="9" fill="#2B3A42"><textPath href="#tp">TextPath9</textPath></text>
  <text x="40" y="430" font-family="Arial, sans-serif" font-size="9" fill="#2B3A42"><a href="#x">Linked9</a></text>
</svg>
SVG

    cat > "$fix_root/docs/slides/diagrams/nested-clip.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <svg x="20" y="20" width="100" height="100">
    <text x="5" y="60" font-family="Arial, sans-serif" font-size="40" fill="#2B3A42">Clipped wide label</text>
  </svg>
</svg>
SVG

    cat > "$fix_root/docs/slides/diagrams/collide.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <text x="40" y="60" font-family="Arial, sans-serif" font-size="40" fill="#2B3A42">gggggg</text>
  <text x="40" y="90" font-family="Arial, sans-serif" font-size="40" fill="#2B3A42">HHHHHH</text>
</svg>
SVG

    cat > "$fix_root/docs/slides/diagrams/badfont.svg" <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1472 756" width="1472" height="756">
  <style>@font-face { font-family: 'BadSvgFont'; src: url('does-not-exist.woff2'); }</style>
  <text x="40" y="80" font-family="BadSvgFont, sans-serif" font-size="40" fill="#2B3A42">FontFail</text>
</svg>
SVG

    printf 'not-a-valid-png' > "$fix_root/docs/slides/assets/corrupt.png"
    printf '<svg xmlns="http://www.w3.org/2000/svg"><broken' > "$fix_root/docs/slides/diagrams/badsvg.svg"

    localize_html() {
        python3 - "$1" <<'PY'
import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
s = s.replace('https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/reveal.css', 'vendor/reveal.css')
s = s.replace('https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/theme/simple.css', 'vendor/theme/simple.css')
s = s.replace('https://cdn.jsdelivr.net/npm/reveal.js@4.6.1/dist/reveal.js', 'vendor/reveal.js')
s = s.replace('https://cdn.jsdelivr.net/npm/marked@12.0.0/marked.min.js', 'vendor/marked.min.js')
s = s.replace("@import url('https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&display=swap');", '')
open(p, 'w', encoding='utf-8').write(s)
PY
    }

    slow_port_file="$fix_root/slow.port"
    python3 - "$slow_port_file" <<'PY' >/dev/null 2>&1 &
import base64, http.server, os, socketserver, sys, time
port_file = sys.argv[1]
PNG = base64.b64decode("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=")
class SlowHandler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        time.sleep(0.4)
        self.send_response(200)
        self.send_header("Content-Type", "image/png")
        self.send_header("Content-Length", str(len(PNG)))
        self.end_headers()
        self.wfile.write(PNG)
    def log_message(self, format, *args):
        pass
with socketserver.TCPServer(("127.0.0.1", 0), SlowHandler) as srv:
    tmp = port_file + ".tmp"
    open(tmp, "w").write(str(srv.server_address[1]))
    os.replace(tmp, port_file)
    srv.serve_forever()
PY
    slow_pid=$!
    for _ in $(seq 1 30); do [ -s "$slow_port_file" ] && break; sleep 0.05; done
    slow_port="$(cat "$slow_port_file")"

    cat > "$fix_root/clean.md" <<MD
# Clean Title

## Subheading

Title paragraph.

![Axe](slides/assets/axe.jpg)

---

## Photo slide

Side text stays left.

- Item one
- Item two

![Photo](slides/assets/axe.jpg)

---

## Clean diagram

![Ok](slides/diagrams/ok.svg)

---

## Translated nested viewport

![Nested ok](slides/diagrams/nested-ok.svg)

---

## Delayed and hidden image slide

- Bullet before image

![Delayed](http://127.0.0.1:$slow_port/slow.png)

---

![Left image](slides/assets/axe.jpg)

![Right image](slides/assets/axe.jpg)

[Reference link](https://example.com)
MD
    DECK_FILE="$fix_root/clean.md" bash "$ROOT/support-files/build-slides-html.sh" "$fix_root/docs/slides/clean.html" >/dev/null
    localize_html "$fix_root/docs/slides/clean.html"

    cat > "$fix_root/defective.md" <<'MD'
# Defective Title

---

## Clipped code block

```text
line 1
line 2
line 3
line 4
line 5
line 6
line 7
```

---

## Nested viewport clip

![Clip](slides/diagrams/nested-clip.svg)

---

## Colliding labels

![Collide](slides/diagrams/collide.svg)

---

## Transforms

![Xform](slides/diagrams/xform.svg)

---

## Text overlap and transform

<p style="transform: scale(0.5); position: relative; left: 950px; top: 0px;">Scaled overlapping text</p>

![Photo](slides/assets/axe.jpg)

---

## Embedded SVG font failure

![Bad font](slides/diagrams/badfont.svg)

---

## Broken hidden image

![Missing](slides/assets/does-not-exist.png)

---

## CSS scale property

<p style="scale: 0.25;">Shrunk by CSS scale property</p>

---

## Hidden SVG

<img src="slides/diagrams/ok.svg" style="display:none" alt="Hidden svg">

---

## Inherited visibility hidden SVG

<div style="visibility:hidden">
<img src="slides/diagrams/ok.svg" alt="Vis hidden svg">
</div>

---

## Legacy SVG under display none ancestor

<div style="display:none">
<img src="slides/diagrams/leg.svg" alt="Legacy display none svg">
</div>

---

## CSS rotate property on ancestor

<div style="rotate: 12deg;">
<p>Rotated ancestor text</p>
</div>

---

## Ancestor opacity zero

<div style="opacity: 0;">
<img src="slides/diagrams/ok.svg" alt="Zero opacity svg">
</div>

---

## Corrupt raster image

![Corrupt](slides/assets/corrupt.png)

---

## Corrupt SVG image

![BadSvg](slides/diagrams/badsvg.svg)
MD
    DECK_FILE="$fix_root/defective.md" bash "$ROOT/support-files/build-slides-html.sh" "$fix_root/docs/slides/defective.html" >/dev/null
    localize_html "$fix_root/docs/slides/defective.html"
    python3 - "$fix_root/docs/slides/defective.html" <<'PY'
import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
s = s.replace('</style>', '  .reveal pre { max-height: 90px; overflow: auto; }\n</style>', 1)
open(p, 'w', encoding='utf-8').write(s)
PY

    cat > "$fix_root/overflow.md" <<'MD'
# Overflow Title

---

## Tall slide

- Line 1
- Line 2
- Line 3
- Line 4
- Line 5
- Line 6
- Line 7
- Line 8
- Line 9
- Line 10
- Line 11
- Line 12
- Line 13
- Line 14
- Line 15
MD
    DECK_FILE="$fix_root/overflow.md" bash "$ROOT/support-files/build-slides-html.sh" "$fix_root/docs/slides/overflow.html" >/dev/null
    localize_html "$fix_root/docs/slides/overflow.html"

    cat > "$fix_root/timeout.md" <<'MD'
# Timeout Title

---

## Stalled decode

![Photo](slides/assets/axe.jpg)
MD
    DECK_FILE="$fix_root/timeout.md" bash "$ROOT/support-files/build-slides-html.sh" "$fix_root/docs/slides/timeout.html" >/dev/null
    localize_html "$fix_root/docs/slides/timeout.html"
    python3 - "$fix_root/docs/slides/timeout.html" <<'PY'
import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
s = s.replace('</head>', '<script>window.createImageBitmap = () => new Promise(() => {});</script>\n</head>', 1)
open(p, 'w', encoding='utf-8').write(s)
PY

    cat > "$fix_root/decode-reject.md" <<'MD'
# Decode Reject Title

---

## Valid raster decode reject

![Photo](slides/assets/axe.jpg)

---

## Valid svg decode reject

![Ok](slides/diagrams/ok.svg)
MD
    DECK_FILE="$fix_root/decode-reject.md" bash "$ROOT/support-files/build-slides-html.sh" "$fix_root/docs/slides/decode-reject.html" >/dev/null
    localize_html "$fix_root/docs/slides/decode-reject.html"
    python3 - "$fix_root/docs/slides/decode-reject.html" <<'PY'
import sys
p = sys.argv[1]
s = open(p, encoding='utf-8').read()
s = s.replace('</head>', '<script>window.createImageBitmap = () => Promise.reject(new Error("decode-reject"));</script>\n</head>', 1)
open(p, 'w', encoding='utf-8').write(s)
PY

    block_args='--host-resolver-rules=MAP * ~NOTFOUND, EXCLUDE 127.0.0.1'

    clean_rc=0
    clean_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/clean.html" AUDIT_METRICS_OUT="$fix_root/clean.json" AUDIT_CHROME_ARGS="$block_args" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || clean_rc=$?
    kill "$slow_pid" 2>/dev/null || true
    def_rc=0
    def_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/defective.html" AUDIT_METRICS_OUT="$fix_root/defective.json" AUDIT_CHROME_ARGS="$block_args" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || def_rc=$?
    to_rc=0
    to_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/timeout.html" AUDIT_METRICS_OUT="$fix_root/timeout.json" AUDIT_CHROME_ARGS="$block_args" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || to_rc=$?
    dr_rc=0
    dr_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/decode-reject.html" AUDIT_METRICS_OUT="$fix_root/decode-reject.json" AUDIT_CHROME_ARGS="$block_args" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || dr_rc=$?
    ov1_rc=0
    ov1_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/overflow.html" AUDIT_CHROME_ARGS="$block_args --window-size=1920,1080" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || ov1_rc=$?
    ov2_rc=0
    ov2_out="$(AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/overflow.html" AUDIT_CHROME_ARGS="$block_args --window-size=1280,720" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || ov2_rc=$?

    busy_port_file="$fix_root/busy.port"
    python3 - "$busy_port_file" "$fix_root" <<'PY' >/dev/null 2>&1 &
import functools, http.server, os, socketserver, sys
port_file, root = sys.argv[1], sys.argv[2]
class Q(http.server.SimpleHTTPRequestHandler):
    def log_message(self, format, *args): pass
with socketserver.TCPServer(("127.0.0.1", 0), functools.partial(Q, directory=root)) as srv:
    open(port_file + ".tmp", "w").write(str(srv.server_address[1]))
    os.replace(port_file + ".tmp", port_file)
    srv.serve_forever()
PY
    busy_pid=$!
    for _ in $(seq 1 30); do [ -s "$busy_port_file" ] && break; sleep 0.05; done
    busy_port="$(cat "$busy_port_file")"
    busy_rc=0
    busy_out="$(PORT="$busy_port" AUDIT_ROOT="$fix_root" AUDIT_PAGE="docs/slides/clean.html" AUDIT_CHROME_ARGS="$block_args" bash "$ROOT/support-files/audit-slides.sh" 2>&1)" || busy_rc=$?
    kill "$busy_pid" 2>/dev/null || true

    if python3 - "$fix_root" "$clean_rc" "$clean_out" "$def_rc" "$def_out" "$ov1_rc" "$ov1_out" "$ov2_rc" "$ov2_out" "$busy_rc" "$busy_out" "$to_rc" "$to_out" "$dr_rc" "$dr_out" <<'PY'
import json, os, sys

fix_root, clean_rc, clean_out, def_rc, def_out, ov1_rc, ov1_out, ov2_rc, ov2_out, busy_rc, busy_out, to_rc, to_out, dr_rc, dr_out = sys.argv[1:16]
clean_rc, def_rc, ov1_rc, ov2_rc, busy_rc, to_rc, dr_rc = int(clean_rc), int(def_rc), int(ov1_rc), int(ov2_rc), int(busy_rc), int(to_rc), int(dr_rc)

clean = json.load(open(os.path.join(fix_root, 'clean.json'), encoding='utf-8'))
defec = json.load(open(os.path.join(fix_root, 'defective.json'), encoding='utf-8'))
to_data = json.load(open(os.path.join(fix_root, 'timeout.json'), encoding='utf-8'))
dr_data = json.load(open(os.path.join(fix_root, 'decode-reject.json'), encoding='utf-8'))

all_ok = True
def emit(name, cond):
    global all_ok
    all_ok &= bool(cond)
    print(('PASS ' if cond else 'FAIL ') + name)

emit("gate browser: clean fixture deck exits 0", clean_rc == 0 and "overflow 0; text-below-body 0; text-overlap 0; labels-below-floor 0; labels-out-of-frame 0; labels-overlapping 0; measure-errors 0" in clean_out)
emit("gate browser: defective fixture deck exits 1", def_rc == 1)

# xform slide is slide 5 in defective.md
x_runs = defec['rows'][4]['svgs'][0]['runs']
x_sizes = {r['text']: r['size'] for r in x_runs}
emit(
    "gate browser: nested viewBox, nonuniform scale, and shear sizes are measured",
    29.0 <= x_sizes.get('NestedVB', 0) <= 31.0 and 3.5 <= x_sizes.get('NonUnif', 0) <= 4.5 and 0.1 <= x_sizes.get('Shear', 0) <= 0.6
)
emit("gate browser: svg textPath label is measured", 8.5 <= x_sizes.get('TextPath9', 0) <= 9.5)
emit("gate browser: svg linked text label is measured", 8.5 <= x_sizes.get('Linked9', 0) <= 9.5)

emit("gate browser: label clipped by a nested svg is flagged", "slide 03: labels-out-of-frame svg=nested-clip" in def_out)
emit("gate browser: clipped code block is flagged", "slide 02: overflow" in def_out and bool(defec['rows'][1]['clipped']))
emit("gate browser: text overlapping an image is flagged", "slide 06: text-overlap" in def_out)
emit("gate browser: transformed body text is flagged", "slide 06: text-below-body" in def_out and bool(defec['rows'][5]['transformed']))
emit("gate browser: css scale property is flagged", "slide 09: text-below-body" in def_out and bool(defec['rows'][8]['transformed']))
emit("gate browser: css rotate property on ancestor is flagged", "slide 13: text-below-body" in def_out and bool(defec['rows'][12]['transformed']))
emit(
    "gate browser: hidden svg is counted and flagged",
    defec['expectedSvg'] == 9
    and any(e.get('slide') == 10 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
    and any(e.get('slide') == 11 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
    and any(e.get('slide') == 12 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
    and any(e.get('slide') == 14 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
)
emit("gate browser: ancestor zero opacity is flagged", any(e.get('slide') == 14 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', [])))
emit("gate browser: colliding labels are flagged and stacked lines are not", "slide 04: labels-overlapping svg=collide" in def_out and "labels-overlapping svg=ok" not in clean_out)

diag_img = clean['rows'][2]['images'][0]
emit("gate browser: diagram image is capped at 756 canvas px", 755.0 <= diag_img['h'] <= 756.5)

photo_row = clean['rows'][1]
two_row = clean['rows'][5]
two_imgs = two_row['images']
two_links = two_row['links']
emit("gate browser: photo-slide class stays exclusive on 1-image slides", 'photo-slide' in photo_row.get('classes', []) and 'two-image-slide' not in photo_row.get('classes', []))
emit(
    "gate browser: two-image-slide renders side-by-side images with link below and excludes photo-slide",
    'two-image-slide' in two_row.get('classes', [])
    and 'photo-slide' not in two_row.get('classes', [])
    and len(two_imgs) == 2
    and two_imgs[0]['right'] <= two_imgs[1]['left']
    and min(two_imgs[0]['bottom'], two_imgs[1]['bottom']) > max(two_imgs[0]['top'], two_imgs[1]['top'])
    and len(two_links) == 1
    and two_links[0]['top'] >= max(two_imgs[0]['bottom'], two_imgs[1]['bottom'])
)

s1 = [l for l in ov1_out.splitlines() if l.startswith('audited ')][-1:]
s2 = [l for l in ov2_out.splitlines() if l.startswith('audited ')][-1:]
emit("gate browser: result is the same at two window sizes", ov1_rc == 1 and ov2_rc == 1 and s1 == s2 and bool(s1))

slow_imgs = clean['rows'][4]['images']
has_slow_ok = bool(slow_imgs) and slow_imgs[0]['w'] >= 0.9 and not clean.get('measureErrors')
has_hidden_err = any(e.get('slide') == 8 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
has_corrupt_raster = any(e.get('slide') == 15 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
has_corrupt_svg = any(e.get('slide') == 16 and e.get('kind') == 'image-load' for e in defec.get('measureErrors', []))
has_hang_timeout = to_rc == 1 and any(e.get('slide') == 2 and e.get('kind') == 'timeout' for e in to_data.get('measureErrors', []))
has_decode_reject = (
    dr_rc == 1
    and any(e.get('slide') == 2 and e.get('kind') == 'image-load' for e in dr_data.get('measureErrors', []))
    and any(e.get('slide') == 3 and e.get('kind') == 'image-load' for e in dr_data.get('measureErrors', []))
)
emit("gate browser: delayed and failed images are handled", has_slow_ok and has_hidden_err)
emit("gate browser: corrupt raster, corrupt svg, and timeout images are flagged", has_corrupt_raster and has_corrupt_svg and has_hang_timeout)
emit("gate browser: raster and svg decode rejections are flagged", has_decode_reject)

has_font_err = any(e.get('slide') == 7 and e.get('kind') == 'font-load' for e in defec.get('measureErrors', []))
emit("gate browser: embedded svg font failure is flagged", has_font_err)

photo_row = clean['rows'][1]
photo_text_right = max(tb['right'] for tb in photo_row['textBoxes'])
photo_img_left = photo_row['images'][0]['left']
emit("gate browser: photo slide places the image beside the text", photo_text_right < photo_img_left)

emit("gate browser: occupied port is rejected", busy_rc != 0 and "failed to bind port" in busy_out)

sys.exit(0 if all_ok else 1)
PY
    then
        :
    else
        fail=1
    fi
    rm -rf "$fix_root"
fi

if [ "$fail" -ne 0 ]; then
    echo "FAILED: slide audit fixture."
    exit 1
fi
echo "PASSED: slide audit fixture (diagram manifest, HTML build, audit judge and collector cases)."
exit 0
