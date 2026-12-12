<#
.SYNOPSIS
  Verify WRITE-CHECKPOINT artifact invariants CK-01 through CK-07.

.DESCRIPTION
  Runs fixture self-tests by default (zero parameters), or checks a git
  transition via -Range or -Live against design-docs/specs/write-checkpoint-artifacts.md.
#>
[CmdletBinding(PositionalBinding = $false)]
param(
    [switch]$Range,
    [string]$BeforeRev,
    [string]$AfterRev,
    [switch]$Live,
    [string]$Date,
    [switch]$ExpectCheckpoint,
    [switch]$Help,
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$RemainingArgs
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

$ScriptPath = $PSCommandPath
$ScriptDir = Split-Path -Parent $ScriptPath
$RepoRoot = Split-Path -Parent $ScriptDir
$PolicyFile = Join-Path (Join-Path (Join-Path $RepoRoot 'ai') 'policies') 'ai-policy-common.md'
$SpecFile = Join-Path (Join-Path (Join-Path $RepoRoot 'design-docs') 'specs') 'write-checkpoint-artifacts.md'
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false, $true)

function Show-Usage {
    Write-Output @'
Usage:
  tests/test-write-checkpoint-artifacts.ps1
  tests/test-write-checkpoint-artifacts.ps1 -Range -BeforeRev <rev> -AfterRev <rev|WORKTREE> [-Date YYYY-MM-DD] [-ExpectCheckpoint]
  tests/test-write-checkpoint-artifacts.ps1 -Live [-Date YYYY-MM-DD] [-ExpectCheckpoint]
  tests/test-write-checkpoint-artifacts.ps1 -Help
'@
}

function Read-Utf8Bytes([string]$Path) {
    return [System.IO.File]::ReadAllBytes($Path)
}

function Write-Utf8NoBom([string]$Path, [string]$Text) {
    [System.IO.File]::WriteAllText($Path, $Text, $Utf8NoBom)
}

function Test-OrdEq([string]$A, [string]$B) {
    return [string]::Equals($A, $B, [System.StringComparison]::Ordinal)
}

function Get-OrdinalSorted([string[]]$Items) {
    if ($null -eq $Items -or $Items.Count -eq 0) {
        return ,([string[]]@())
    }
    $copy = [string[]]::new($Items.Count)
    [System.Array]::Copy($Items, $copy, $Items.Count)
    [System.Array]::Sort($copy, [System.StringComparer]::Ordinal)
    return ,$copy
}

function Get-NormalizedLinesFromText([string]$Text) {
    if ($Text.Length -gt 0 -and $Text[0] -eq [char]0xFEFF) {
        $Text = $Text.Substring(1)
    }
    $raw = $Text.Split(@("`n"), [System.StringSplitOptions]::None)
    if ($raw.Count -gt 0 -and (Test-OrdEq $raw[$raw.Count - 1] '')) {
        if ($raw.Count -eq 1) {
            return ,([string[]]@())
        }
        $raw = $raw[0..($raw.Count - 2)]
    }
    $out = [System.Collections.Generic.List[string]]::new($raw.Count)
    foreach ($ln in $raw) {
        $lnNoCr = $ln -replace "`r\z", ''
        $out.Add(($lnNoCr -replace '[ \t]+$', ''))
    }
    return ,([string[]]$out.ToArray())
}

function Read-FileBytesSafe([string]$Path, [string]$Label) {
    try {
        return [pscustomobject]@{ Ok = $true; Bytes = [System.IO.File]::ReadAllBytes($Path); Error = '' }
    } catch {
        return [pscustomobject]@{ Ok = $false; Bytes = [byte[]]@(); Error = $_.Exception.Message }
    }
}

function Get-NormalizedLinesFromBytesChecked([byte[]]$Bytes) {
    if ($null -eq $Bytes -or $Bytes.Length -eq 0) {
        return [pscustomobject]@{ Ok = $true; Lines = [string[]]@(); Error = '' }
    }
    try {
        if ($Bytes.Length -ge 3 -and $Bytes[0] -eq 0xEF -and $Bytes[1] -eq 0xBB -and $Bytes[2] -eq 0xBF) {
            $text = $Utf8NoBom.GetString($Bytes, 3, $Bytes.Length - 3)
        } else {
            $text = $Utf8NoBom.GetString($Bytes)
        }
        [string[]]$res = Get-NormalizedLinesFromText -Text $text
        return [pscustomobject]@{ Ok = $true; Lines = $res; Error = '' }
    } catch {
        return [pscustomobject]@{ Ok = $false; Lines = [string[]]@(); Error = $_.Exception.Message }
    }
}

function Get-NormalizedLines([string]$Path) {
    $bytes = [System.IO.File]::ReadAllBytes($Path)
    $dec = Get-NormalizedLinesFromBytesChecked -Bytes $bytes
    if (-not $dec.Ok) {
        throw [System.InvalidOperationException]::new("Invalid UTF-8 bytes in ${Path}: $($dec.Error)")
    }
    return ,([string[]]$dec.Lines)
}

function Get-ExactSubdirSafe([string]$ParentDir, [string]$ExactName) {
    if ([string]::IsNullOrEmpty($ParentDir) -or -not (Test-Path -LiteralPath $ParentDir -PathType Container)) {
        return [pscustomobject]@{ Ok = $true; Path = $null; Error = '' }
    }
    try {
        foreach ($di in ([System.IO.DirectoryInfo]::new($ParentDir)).GetDirectories()) {
            if (Test-OrdEq $di.Name $ExactName) {
                return [pscustomobject]@{ Ok = $true; Path = $di.FullName; Error = '' }
            }
        }
        return [pscustomobject]@{ Ok = $true; Path = $null; Error = '' }
    } catch {
        return [pscustomobject]@{ Ok = $false; Path = $null; Error = $_.Exception.Message }
    }
}

function Get-MdFilesSafe([string]$DirPath) {
    if ([string]::IsNullOrEmpty($DirPath)) {
        return [pscustomobject]@{ Ok = $true; Files = [System.IO.FileInfo[]]@(); Error = '' }
    }
    try {
        $files = [System.IO.FileInfo[]](([System.IO.DirectoryInfo]::new($DirPath)).GetFiles('*.md'))
        return [pscustomobject]@{ Ok = $true; Files = $files; Error = '' }
    } catch {
        return [pscustomobject]@{ Ok = $false; Files = [System.IO.FileInfo[]]@(); Error = $_.Exception.Message }
    }
}

function Read-TreeToOrdinalBlobs([string]$RootDir) {
    $map = [System.Collections.Generic.Dictionary[string, byte[]]]::new([System.StringComparer]::Ordinal)
    $aiRes = Get-ExactSubdirSafe -ParentDir $RootDir -ExactName 'ai'
    if (-not $aiRes.Ok) {
        [Console]::Error.WriteLine("UNUSABLE: failed to enumerate $RootDir ($($aiRes.Error)).")
        return $null
    }
    $stateRes = Get-ExactSubdirSafe -ParentDir $aiRes.Path -ExactName 'state'
    if (-not $stateRes.Ok) {
        [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/ ($($stateRes.Error)).")
        return $null
    }
    if ($null -ne $stateRes.Path) {
        $stateFilesRes = Get-MdFilesSafe -DirPath $stateRes.Path
        if (-not $stateFilesRes.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/state/ ($($stateFilesRes.Error)).")
            return $null
        }
        foreach ($fi in $stateFilesRes.Files) {
            $rd = Read-FileBytesSafe -Path $fi.FullName -Label "ai/state/$($fi.Name)"
            if (-not $rd.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: failed to read ai/state/$($fi.Name) ($($rd.Error)).")
                return $null
            }
            $map["ai/state/$($fi.Name)"] = $rd.Bytes
        }
    }
    $cpRes = Get-ExactSubdirSafe -ParentDir $aiRes.Path -ExactName 'daily-checkpoints'
    if (-not $cpRes.Ok) {
        [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/ ($($cpRes.Error)).")
        return $null
    }
    if ($null -ne $cpRes.Path) {
        $cpFilesRes = Get-MdFilesSafe -DirPath $cpRes.Path
        if (-not $cpFilesRes.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/daily-checkpoints/ ($($cpFilesRes.Error)).")
            return $null
        }
        foreach ($fi in $cpFilesRes.Files) {
            $rd = Read-FileBytesSafe -Path $fi.FullName -Label "ai/daily-checkpoints/$($fi.Name)"
            if (-not $rd.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: failed to read ai/daily-checkpoints/$($fi.Name) ($($rd.Error)).")
                return $null
            }
            $map["ai/daily-checkpoints/$($fi.Name)"] = $rd.Bytes
        }
    }
    return $map
}

function Get-SpecIds([string]$SpecPath) {
    $lines = Get-NormalizedLines -Path $SpecPath
    $inSec = $false
    $ids = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($line in $lines) {
        if (-not $inSec -and (Test-OrdEq $line '## Failure Modes')) {
            $inSec = $true
            continue
        }
        if ($inSec -and $line -cmatch '^## ') { break }
        if ($inSec) {
            foreach ($m in [regex]::Matches($line, 'CK-[0-9][0-9]')) {
                [void]$ids.Add($m.Value)
            }
        }
    }
    return (Get-OrdinalSorted -Items ([string[]]@($ids)))
}

function Get-ImplIds([string]$ScriptFile) {
    $lines = Get-NormalizedLines -Path $ScriptFile
    $inFn = $false
    $ids = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($line in $lines) {
        if (-not $inFn -and $line -cmatch '^function Invoke-CheckpointTransition\b') {
            $inFn = $true
            continue
        }
        if ($inFn -and $line -cmatch '^\}$') { break }
        if ($inFn -and $line -cmatch 'Emit-Fail\s+.*FAIL CK-[0-9][0-9]') {
            foreach ($m in [regex]::Matches($line, 'CK-[0-9][0-9]')) {
                [void]$ids.Add($m.Value)
            }
        }
    }
    return (Get-OrdinalSorted -Items ([string[]]@($ids)))
}

function Test-SpecConsistency([string]$SpecPath, [string]$ScriptFile) {
    if (-not (Test-Path -LiteralPath $SpecPath -PathType Leaf)) {
        [Console]::Error.WriteLine("FAIL SPEC: missing spec file $SpecPath")
        return $false
    }
    if (-not (Test-Path -LiteralPath $ScriptFile -PathType Leaf)) {
        [Console]::Error.WriteLine("FAIL SPEC: missing checker script $ScriptFile")
        return $false
    }
    $specIds = (Get-SpecIds -SpecPath $SpecPath) -join ' '
    $implIds = (Get-ImplIds -ScriptFile $ScriptFile) -join ' '
    if ([string]::IsNullOrEmpty($implIds) -or -not (Test-OrdEq $specIds $implIds)) {
        [Console]::Error.WriteLine("FAIL SPEC: ID mismatch between spec ($specIds) and checker ($implIds)")
        return $false
    }
    return $true
}

function Test-EndMarker([string[]]$Lines, [string]$Type, [string]$Label) {
    $endMarker = "<!-- STATE-FILE-HEADER: $Type END -->"
    $cnt = 0
    foreach ($ln in $Lines) {
        if (Test-OrdEq $ln $endMarker) { $cnt++ }
    }
    if ($cnt -ne 1) {
        [Console]::Error.WriteLine("UNUSABLE: $Label missing or duplicate canonical header END marker ($endMarker). Run repair state files, commit that repair on its own, then checkpoint and re-run; or use -Range -BeforeRev <revision> -AfterRev WORKTREE against a header-bearing revision.")
        return $false
    }
    return $true
}

function Invoke-GitRaw {
    param(
        [string]$RepoDir,
        [string[]]$GitArgs,
        [string]$StdinText,
        [switch]$ClearGitEnv,
        [string]$GlobalGitConfigPath = ''
    )
    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = 'git'
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.RedirectStandardInput = ($null -ne $StdinText)
    if ($ClearGitEnv) {
        foreach ($evName in @('GIT_DIR', 'GIT_WORK_TREE', 'GIT_INDEX_FILE', 'GIT_OBJECT_DIRECTORY', 'GIT_ALTERNATE_OBJECT_DIRECTORIES', 'GIT_COMMON_DIR', 'GIT_PREFIX', 'GIT_CONFIG_PARAMETERS', 'GIT_CONFIG_COUNT', 'GIT_CONFIG_SYSTEM', 'GIT_TEMPLATE_DIR')) {
            [void]$psi.Environment.Remove($evName)
        }
        $psi.Environment['GIT_CONFIG_NOSYSTEM'] = '1'
        if (-not [string]::IsNullOrEmpty($GlobalGitConfigPath)) {
            $psi.Environment['GIT_CONFIG_GLOBAL'] = $GlobalGitConfigPath
        } else {
            [void]$psi.Environment.Remove('GIT_CONFIG_GLOBAL')
        }
    }
    [void]$psi.ArgumentList.Add('-C')
    [void]$psi.ArgumentList.Add($RepoDir)
    foreach ($a in $GitArgs) {
        [void]$psi.ArgumentList.Add($a)
    }

    try {
        $proc = [System.Diagnostics.Process]::Start($psi)
    } catch {
        return [pscustomobject]@{
            ExitCode = 127
            StdoutBytes = [byte[]]@()
            StdoutUtf8 = ''
            Stderr = $_.Exception.Message
        }
    }
    $msOut = [System.IO.MemoryStream]::new()
    $outTask = $proc.StandardOutput.BaseStream.CopyToAsync($msOut)
    $errTask = $proc.StandardError.ReadToEndAsync()
    if ($null -ne $StdinText) {
        $sw = [System.IO.StreamWriter]::new($proc.StandardInput.BaseStream, $Utf8NoBom)
        $sw.Write($StdinText)
        $sw.Flush()
        $sw.Dispose()
    }
    [System.Threading.Tasks.Task]::WaitAll(@($outTask, $errTask))
    $proc.WaitForExit()
    $stderrText = $errTask.Result
    return [pscustomobject]@{
        ExitCode = $proc.ExitCode
        StdoutBytes = $msOut.ToArray()
        StdoutUtf8 = [System.Text.Encoding]::UTF8.GetString($msOut.ToArray())
        Stderr = $stderrText
    }
}

function Get-DaysFromCivil([int]$y, [int]$m, [int]$d) {
    if ($m -le 2) { $y -= 1 }
    [int64]$era = [math]::Truncate($y / 400.0)
    [int64]$yoe = $y - $era * 400
    $mAdj = if ($m -gt 2) { -3 } else { 9 }
    [int64]$doy = [math]::Truncate((153 * ($m + $mAdj) + 2) / 5.0) + $d - 1
    [int64]$doe = $yoe * 365 + [int64][math]::Truncate($yoe / 4.0) - [int64][math]::Truncate($yoe / 100.0) + $doy
    return [int64]($era * 146097 + $doe - 719468)
}

function Get-RuneLength([string]$Text) {
    $cnt = 0
    foreach ($r in $Text.EnumerateRunes()) {
        $null = $r
        $cnt++
    }
    return $cnt
}

function Test-ArraysOrdinalEqual([string[]]$A, [string[]]$B) {
    if ($A.Count -ne $B.Count) { return $false }
    for ($i = 0; $i -lt $A.Count; $i++) {
        if (-not (Test-OrdEq $A[$i] $B[$i])) { return $false }
    }
    return $true
}

function Get-ItemLines([string[]]$NormLines, [string]$Type) {
    $endMarker = "<!-- STATE-FILE-HEADER: $Type END -->"
    $after = $false
    $items = [System.Collections.Generic.List[string]]::new()
    foreach ($ln in $NormLines) {
        if (-not $after) {
            if (Test-OrdEq $ln $endMarker) { $after = $true }
            continue
        }
        if (-not (Test-OrdEq $ln '') -and $ln -cnotmatch '^#{1,6}([ \t]|$)') {
            $items.Add($ln)
        }
    }
    return ,([string[]]$items.ToArray())
}

function Get-DiaryTailAndH2([string[]]$NormLines) {
    $inFence = $false
    $on = $false
    $h2Count = 0
    $tail = [System.Collections.Generic.List[string]]::new()
    foreach ($ln in $NormLines) {
        if ($ln -cmatch '^```') {
            $inFence = -not $inFence
            if ($on) { $tail.Add($ln) }
            continue
        }
        if (-not $inFence -and $ln -cmatch '^## ') {
            $on = $true
            $h2Count++
        }
        if ($on) {
            $tail.Add($ln)
        }
    }
    return [pscustomobject]@{
        Tail = [string[]]$tail.ToArray()
        H2Count = $h2Count
    }
}

function Invoke-CheckpointTransition {
    param(
        [string]$BeforeRoot = '',
        [string]$AfterRoot = '',
        [string]$DateStr,
        [string]$RepoDir = '',
        [switch]$ExpectCp,
        [System.Collections.Generic.Dictionary[string, byte[]]]$BeforeBlobs = $null,
        [System.Collections.Generic.Dictionary[string, byte[]]]$AfterBlobs = $null
    )
    if ($DateStr -cnotmatch '\A([0-9]{4})-([0-9]{2})-([0-9]{2})\z') {
        [Console]::Error.WriteLine("UNUSABLE: invalid date '$DateStr' (expected YYYY-MM-DD).")
        return 2
    }
    if ($null -eq $BeforeBlobs) {
        $BeforeBlobs = Read-TreeToOrdinalBlobs -RootDir $BeforeRoot
        if ($null -eq $BeforeBlobs) { return 2 }
    }
    if ($null -eq $AfterBlobs) {
        $AfterBlobs = Read-TreeToOrdinalBlobs -RootDir $AfterRoot
        if ($null -eq $AfterBlobs) { return 2 }
    }

    $stateFiles = @('context.md', 'progress.md', 'next-steps.md')
    foreach ($sf in $stateFiles) {
        $sk = "ai/state/$sf"
        if (-not $BeforeBlobs.ContainsKey($sk) -or -not $AfterBlobs.ContainsKey($sk)) {
            [Console]::Error.WriteLine("UNUSABLE: missing state file ai/state/$sf in before or after tree.")
            return 2
        }
    }

    $bState = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    $aState = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    foreach ($sf in $stateFiles) {
        $sk = "ai/state/$sf"
        $bDec = Get-NormalizedLinesFromBytesChecked -Bytes $BeforeBlobs[$sk]
        if (-not $bDec.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: invalid UTF-8 in before/ai/state/$sf ($($bDec.Error)).")
            return 2
        }
        $aDec = Get-NormalizedLinesFromBytesChecked -Bytes $AfterBlobs[$sk]
        if (-not $aDec.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: invalid UTF-8 in after/ai/state/$sf ($($aDec.Error)).")
            return 2
        }
        $bState[$sf] = [string[]]$bDec.Lines
        $aState[$sf] = [string[]]$aDec.Lines
        if (-not (Test-EndMarker -Lines $bState[$sf] -Type $sf -Label "before/ai/state/$sf")) { return 2 }
        if (-not (Test-EndMarker -Lines $aState[$sf] -Type $sf -Label "after/ai/state/$sf")) { return 2 }
    }

    $diarySet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($k in $BeforeBlobs.Keys) {
        if ($k -cmatch '\Aai/daily-checkpoints/([^/]+\.md)\z') {
            [void]$diarySet.Add($Matches[1])
        }
    }
    foreach ($k in $AfterBlobs.Keys) {
        if ($k -cmatch '\Aai/daily-checkpoints/([^/]+\.md)\z') {
            [void]$diarySet.Add($Matches[1])
        }
    }
    [void]$diarySet.Add("$DateStr.md")
    $diaryNames = Get-OrdinalSorted -Items ([string[]]@($diarySet))

    $bDiaryExists = [System.Collections.Generic.Dictionary[string, bool]]::new([System.StringComparer]::Ordinal)
    $aDiaryExists = [System.Collections.Generic.Dictionary[string, bool]]::new([System.StringComparer]::Ordinal)
    $bDiaryLines = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    $aDiaryLines = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    $diaryChanged = [System.Collections.Generic.Dictionary[string, bool]]::new([System.StringComparer]::Ordinal)
    $anyDiaryChanged = $false

    foreach ($d in $diaryNames) {
        $dk = "ai/daily-checkpoints/$d"
        $bEx = $BeforeBlobs.ContainsKey($dk)
        $aEx = $AfterBlobs.ContainsKey($dk)
        $bDiaryExists[$d] = $bEx
        $aDiaryExists[$d] = $aEx
        [string[]]$bLines = [string[]]@()
        if ($bEx) {
            $bDecD = Get-NormalizedLinesFromBytesChecked -Bytes $BeforeBlobs[$dk]
            if (-not $bDecD.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: invalid UTF-8 in before/ai/daily-checkpoints/$d ($($bDecD.Error)).")
                return 2
            }
            $bLines = [string[]]$bDecD.Lines
        }
        [string[]]$aLines = [string[]]@()
        if ($aEx) {
            $aDecD = Get-NormalizedLinesFromBytesChecked -Bytes $AfterBlobs[$dk]
            if (-not $aDecD.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: invalid UTF-8 in after/ai/daily-checkpoints/$d ($($aDecD.Error)).")
                return 2
            }
            $aLines = [string[]]$aDecD.Lines
        }
        $bDiaryLines[$d] = $bLines
        $aDiaryLines[$d] = $aLines

        $changed = ($bEx -ne $aEx) -or (-not (Test-ArraysOrdinalEqual -A $bLines -B $aLines))
        $diaryChanged[$d] = $changed
        if ($changed) { $anyDiaryChanged = $true }

        if ($changed -or (Test-OrdEq $d "$DateStr.md")) {
            if ($bEx -and -not (Test-EndMarker -Lines $bLines -Type 'daily-checkpoint' -Label "before/ai/daily-checkpoints/$d")) { return 2 }
            if ($aEx -and -not (Test-EndMarker -Lines $aLines -Type 'daily-checkpoint' -Label "after/ai/daily-checkpoints/$d")) { return 2 }
        }
    }

    if (-not $ExpectCp -and -not $anyDiaryChanged -and
        (Test-ArraysOrdinalEqual -A $bState['context.md'] -B $aState['context.md']) -and
        (Test-ArraysOrdinalEqual -A $bState['progress.md'] -B $aState['progress.md']) -and
        (Test-ArraysOrdinalEqual -A $bState['next-steps.md'] -B $aState['next-steps.md'])) {
        [Console]::Out.WriteLine('PASS: no checkpoint transition')
        return 0
    }

    $rc = 0
    $outLines = [System.Collections.Generic.List[string]]::new()
    function Emit-Fail([string]$Msg) { $outLines.Add($Msg) }
    $anyDiaryGainedH2 = $false
    $dateDiaryGainedH2 = $false
    $appendedDiary = [System.Collections.Generic.List[string]]::new()

    foreach ($d in $diaryNames) {
        if (-not ($diaryChanged[$d] -or (Test-OrdEq $d "$DateStr.md"))) { continue }
        $bInfo = Get-DiaryTailAndH2 -NormLines $bDiaryLines[$d]
        $aInfo = Get-DiaryTailAndH2 -NormLines $aDiaryLines[$d]
        $bTail = $bInfo.Tail
        $aTail = $aInfo.Tail

        $prefixOk = $true
        if ($bDiaryExists[$d] -and -not $aDiaryExists[$d]) {
            $prefixOk = $false
        } elseif ($bTail.Count -gt 0) {
            if ($aTail.Count -lt $bTail.Count) {
                $prefixOk = $false
            } else {
                for ($i = 0; $i -lt $bTail.Count; $i++) {
                    if (-not (Test-OrdEq $bTail[$i] $aTail[$i])) {
                        $prefixOk = $false
                        break
                    }
                }
            }
        }

        if (-not $prefixOk) {
            Emit-Fail "FAIL CK-06 ai/daily-checkpoints/${d}: earlier diary content modified or removed"
            $rc = 1
            $bCounts = [System.Collections.Generic.Dictionary[string, int]]::new([System.StringComparer]::Ordinal)
            foreach ($ln in $bTail) {
                if ($bCounts.ContainsKey($ln)) { $bCounts[$ln]++ } else { $bCounts[$ln] = 1 }
            }
            foreach ($ln in $aTail) {
                if ($bCounts.ContainsKey($ln) -and $bCounts[$ln] -gt 0) {
                    $bCounts[$ln]--
                } else {
                    $appendedDiary.Add($ln)
                }
            }
        } else {
            for ($i = $bTail.Count; $i -lt $aTail.Count; $i++) {
                $appendedDiary.Add($aTail[$i])
            }
        }

        if ($aInfo.H2Count -gt $bInfo.H2Count) {
            $anyDiaryGainedH2 = $true
            if (Test-OrdEq $d "$DateStr.md") {
                $dateDiaryGainedH2 = $true
            }
        }
    }

    $bItems = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    $aItems = [System.Collections.Generic.Dictionary[string, string[]]]::new([System.StringComparer]::Ordinal)
    $stateChanged = $false
    foreach ($sf in $stateFiles) {
        [string[]]$bi = Get-ItemLines -NormLines $bState[$sf] -Type $sf
        [string[]]$ai = Get-ItemLines -NormLines $aState[$sf] -Type $sf
        $bItems[$sf] = $bi
        $aItems[$sf] = $ai
        [string[]]$biSorted = Get-OrdinalSorted -Items $bi
        [string[]]$aiSorted = Get-OrdinalSorted -Items $ai
        if (-not (Test-ArraysOrdinalEqual -A $biSorted -B $aiSorted)) {
            $stateChanged = $true
        }
    }

    if ($stateChanged -and -not $anyDiaryGainedH2) {
        Emit-Fail "FAIL CK-06 ai/daily-checkpoints/${DateStr}.md: state files changed without adding a diary heading"
        $rc = 1
    }
    if ($ExpectCp -and -not $dateDiaryGainedH2) {
        Emit-Fail "FAIL CK-06 ai/daily-checkpoints/${DateStr}.md: expected a new second-level heading for checkpoint"
        $rc = 1
    }

    # CK-08 and CK-09: diary shape in the appended content.
    $exemptSection = $false
    $inFence = $false
    $fenceMark = ''
    foreach ($rawLine in $appendedDiary) {
        if ($rawLine -cmatch '^ {0,3}(```|~~~)') {
            $mark = $Matches[1]
            if (-not $inFence) { $inFence = $true; $fenceMark = $mark }
            elseif ($mark -ceq $fenceMark) { $inFence = $false }
        }
        if ((-not $inFence) -and ($rawLine -cmatch '^##+[ \t]')) {
            $title = $rawLine -creplace '^##+[ \t]+', ''
            $exemptSection = ($title -cmatch '^(Archived progress entries|Condensed originals)')
            if ($title -cmatch '^(Current position|Next steps|Transaction log)') {
                Emit-Fail "FAIL CK-09 ai/daily-checkpoints/${DateStr}.md: appended section has a report heading ($title)"
                $rc = 1
            }
            continue
        }
        if ($rawLine -cmatch '^[ \t]*$') { continue }
        $shapeLine = $rawLine -creplace '^[ \t]*([-*][ \t]+)?', ''
        if ($shapeLine.StartsWith('Checkpoint checker accepted: ', [System.StringComparison]::Ordinal)) { continue }
        $shapeLen = Get-RuneLength -Text $rawLine
        if (-not $exemptSection -and $shapeLen -gt 300) {
            Emit-Fail "FAIL CK-08 ai/daily-checkpoints/${DateStr}.md: appended line exceeds 300 characters ($shapeLen chars)"
            $rc = 1
        }
    }

    # Extract CK-05 and CK-07 waivers from appended diary lines.
    $waiversCk05 = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $waiversCk07 = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    foreach ($rawLine in $appendedDiary) {
        $line = $rawLine -replace '^[ \t]*([-*][ \t]+)?', ''
        if ($line.StartsWith('Checkpoint checker accepted: CK-05 ', [System.StringComparison]::Ordinal)) {
            $rest = $line.Substring('Checkpoint checker accepted: CK-05 '.Length)
            $sep = $rest.IndexOf(' | ', [System.StringComparison]::Ordinal)
            if ($sep -gt 0) {
                $wsf = $rest.Substring(0, $sep)
                $witem = $rest.Substring($sep + 3)
                if ((Test-OrdEq $wsf 'context.md') -or (Test-OrdEq $wsf 'progress.md') -or (Test-OrdEq $wsf 'next-steps.md')) {
                    [void]$waiversCk05.Add("$wsf|$witem")
                }
            }
        } elseif ($line.StartsWith('Checkpoint checker accepted: CK-07 ', [System.StringComparison]::Ordinal)) {
            $rest = $line.Substring('Checkpoint checker accepted: CK-07 '.Length)
            $sep1 = $rest.IndexOf(' | ', [System.StringComparison]::Ordinal)
            if ($sep1 -gt 0) {
                $wsf = $rest.Substring(0, $sep1)
                $rest2 = $rest.Substring($sep1 + 3)
                $sep2 = $rest2.IndexOf(' | ', [System.StringComparison]::Ordinal)
                if ($sep2 -gt 0) {
                    $wtok = $rest2.Substring(0, $sep2)
                    $witem = $rest2.Substring($sep2 + 3)
                    if (((Test-OrdEq $wsf 'context.md') -or (Test-OrdEq $wsf 'progress.md') -or (Test-OrdEq $wsf 'next-steps.md')) -and ($wtok -cmatch '\A[0-9a-fA-F]{7,40}\z')) {
                        [void]$waiversCk07.Add("$wsf|$wtok|$witem")
                    }
                }
            }
        }
    }

    # CK-01: removed progress.md item lines matched via Kuhn's global bipartite matching (verbatim or single leading -/* bullet).
    $aPrgCounts = [System.Collections.Generic.Dictionary[string, int]]::new([System.StringComparer]::Ordinal)
    foreach ($ln in $aItems['progress.md']) {
        if ($aPrgCounts.ContainsKey($ln)) { $aPrgCounts[$ln]++ } else { $aPrgCounts[$ln] = 1 }
    }
    $removedPrg = [System.Collections.Generic.List[string]]::new()
    foreach ($ln in $bItems['progress.md']) {
        if ($aPrgCounts.ContainsKey($ln) -and $aPrgCounts[$ln] -gt 0) {
            $aPrgCounts[$ln]--
        } else {
            $removedPrg.Add($ln)
        }
    }
    if ($removedPrg.Count -gt 0) {
        $nApp = $appendedDiary.Count
        $appRaw = [string[]]$appendedDiary.ToArray()
        $appStrip = [string[]]::new($nApp)
        for ($v = 0; $v -lt $nApp; $v++) {
            $appStrip[$v] = $appRaw[$v] -replace '^[ \t]*[-*][ \t]+', ''
        }
        $matchV = [int[]]::new($nApp)
        for ($v = 0; $v -lt $nApp; $v++) { $matchV[$v] = -1 }

        $ck01Missing = $false
        $tryMatch = $null
        $tryMatch = {
            param([int]$u, [bool[]]$seen)
            $reqU = $removedPrg[$u]
            for ($v = 0; $v -lt $nApp; $v++) {
                if (-not $seen[$v] -and ((Test-OrdEq $appRaw[$v] $reqU) -or (Test-OrdEq $appStrip[$v] $reqU))) {
                    $seen[$v] = $true
                    if ($matchV[$v] -lt 0 -or (& $tryMatch $matchV[$v] $seen)) {
                        $matchV[$v] = $u
                        return $true
                    }
                }
            }
            return $false
        }
        for ($u = 0; $u -lt $removedPrg.Count; $u++) {
            $seen = [bool[]]::new($nApp)
            if (-not (& $tryMatch $u $seen)) {
                $ck01Missing = $true
                break
            }
        }
        if ($ck01Missing) {
            Emit-Fail 'FAIL CK-01 ai/state/progress.md: removed entry missing from appended diary'
            $rc = 1
        }
    }

    # CK-02: progress.md entry dates never decrease from top to bottom.
    $prevDate = ''
    foreach ($ln in $aItems['progress.md']) {
        if ($ln -cmatch '\A\[([0-9]{4}-[0-9]{2}-[0-9]{2})\]') {
            $dCur = $Matches[1]
            if (-not (Test-OrdEq $prevDate '') -and [string]::Compare($dCur, $prevDate, [System.StringComparison]::Ordinal) -lt 0) {
                Emit-Fail "FAIL CK-02 ai/state/progress.md: entry dates out of chronological order ($dCur < $prevDate)"
                $rc = 1
                break
            }
            $prevDate = $dCur
        }
    }

    # CK-03: no progress.md entry dated more than 14 days before DateStr (integer days_from_civil parity).
    if ($DateStr -cmatch '\A([0-9]{4})-([0-9]{2})-([0-9]{2})\z') {
        $refDays = Get-DaysFromCivil ([int]$Matches[1]) ([int]$Matches[2]) ([int]$Matches[3])
        foreach ($ln in $aItems['progress.md']) {
            if ($ln -cmatch '\A\[([0-9]{4})-([0-9]{2})-([0-9]{2})\]') {
                $entryDate = $Matches[0]
                $entryDays = Get-DaysFromCivil ([int]$Matches[1]) ([int]$Matches[2]) ([int]$Matches[3])
                if (($refDays - $entryDays) -gt 14) {
                    Emit-Fail "FAIL CK-03 ai/state/progress.md: entry older than 14 days ($entryDate vs $DateStr)"
                    $rc = 1
                    break
                }
            }
        }
    } else {
        [Console]::Error.WriteLine("UNUSABLE: invalid date '$DateStr' (expected YYYY-MM-DD).")
        return 2
    }

    # CK-04: no ticked or struck-through item in after next-steps.md.
    foreach ($ln in $aItems['next-steps.md']) {
        $t = $ln -replace '^[ \t]*([-*][ \t]+)?', ''
        if ($t -cmatch '^\[[xX]\]([ \t]|$)') {
            Emit-Fail 'FAIL CK-04 ai/state/next-steps.md: completed or struck-through item present (ticked)'
            $rc = 1
            break
        }
        if ($t -cmatch '^~~.*~~$' -and $t.Length -gt 4) {
            $mid = $t.Substring(2, $t.Length - 4)
            if (-not $mid.Contains('~~', [System.StringComparison]::Ordinal)) {
                Emit-Fail 'FAIL CK-04 ai/state/next-steps.md: completed or struck-through item present (struck)'
                $rc = 1
                break
            }
        }
    }

    # CK-05 and CK-07 on new item lines in all three state files.
    $gitValid = $false
    if (-not [string]::IsNullOrEmpty($RepoDir)) {
        $chkRepo = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('rev-parse', '--is-inside-work-tree')
        if ($chkRepo.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: failed repository probe for '$RepoDir' during CK-07 ($($chkRepo.Stderr.Trim())).")
            return 2
        }
        $gitValid = $true
    }

    foreach ($sf in $stateFiles) {
        $bSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
        foreach ($bl in $bItems[$sf]) { [void]$bSet.Add($bl) }
        $newLines = [System.Collections.Generic.List[string]]::new()
        foreach ($al in $aItems[$sf]) {
            if (-not $bSet.Contains($al)) { $newLines.Add($al) }
        }

        # CK-05
        foreach ($nl in $newLines) {
            $rLen = Get-RuneLength -Text $nl
            if ($rLen -gt 300 -and -not $waiversCk05.Contains("$sf|$nl")) {
                Emit-Fail "FAIL CK-05 ai/state/${sf}: new item line exceeds 300 characters ($rLen chars)"
                $rc = 1
                break
            }
        }

        # CK-07
        if ($gitValid) {
            $tokSet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
            foreach ($nl in $newLines) {
                foreach ($m in [regex]::Matches($nl, '`([0-9a-fA-F]+)`')) {
                    $tok = $m.Groups[1].Value
                    if ($tok.Length -ge 7 -and $tok.Length -le 40 -and -not $waiversCk07.Contains("$sf|$tok|$nl")) {
                        [void]$tokSet.Add($tok)
                    }
                }
            }
            foreach ($tok in (Get-OrdinalSorted -Items ([string[]]@($tokSet)))) {
                $lcTok = $tok.ToLowerInvariant()
                $disRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('rev-parse', "--disambiguate=$lcTok")
                if ($disRes.ExitCode -ne 0) {
                    [Console]::Error.WriteLine("UNUSABLE: git rev-parse --disambiguate=$lcTok failed during CK-07 ($($disRes.Stderr.Trim())).")
                    return 2
                }
                if (-not [string]::IsNullOrWhiteSpace($disRes.StdoutUtf8)) {
                    $catRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('cat-file', '--batch-check=%(objecttype)') -StdinText $disRes.StdoutUtf8
                    if ($catRes.ExitCode -ne 0) {
                        [Console]::Error.WriteLine("UNUSABLE: git cat-file failed during CK-07 ($($catRes.Stderr.Trim())).")
                        return 2
                    }
                    $types = @($catRes.StdoutUtf8 -split "`r?`n" | Where-Object { -not (Test-OrdEq $_ '') })
                    $hasCommit = $false
                    foreach ($tp in $types) {
                        if (Test-OrdEq $tp 'commit') { $hasCommit = $true; break }
                    }
                    if ($hasCommit) {
                        Emit-Fail "FAIL CK-07 ai/state/${sf}: backticked commit hash present ($tok)"
                        $rc = 1
                    }
                }
            }
        }
    }

    if ($rc -eq 0) {
        if (-not $stateChanged -and -not $anyDiaryChanged -and -not $ExpectCp) {
            $outLines.Add('PASS: no checkpoint transition')
        } else {
            $outLines.Add('PASS: checkpoint artifacts verified')
        }
    }
    foreach ($ol in $outLines) {
        [Console]::Out.WriteLine($ol)
    }
    return $rc
}

function Invoke-GitMode {
    param(
        [string]$BeforeRevArg,
        [string]$AfterRevArg,
        [string]$DateArg,
        [switch]$ExpectCp,
        [string]$RepoDir
    )
    $chkGit = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('rev-parse', '--is-inside-work-tree')
    if ($chkGit.ExitCode -ne 0) {
        [Console]::Error.WriteLine("UNUSABLE: $RepoDir is not a git repository.")
        return 2
    }
    $chkBefore = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('rev-parse', '--verify', "${BeforeRevArg}^{tree}")
    if ($chkBefore.ExitCode -ne 0) {
        [Console]::Error.WriteLine("UNUSABLE: invalid before revision $BeforeRevArg.")
        return 2
    }
    if (-not (Test-OrdEq $AfterRevArg 'WORKTREE')) {
        $chkAfter = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('rev-parse', '--verify', "${AfterRevArg}^{tree}")
        if ($chkAfter.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: invalid after revision $AfterRevArg.")
            return 2
        }
    }

    $dateVal = $DateArg
    if (-not [string]::IsNullOrEmpty($dateVal) -and $dateVal -cnotmatch '\A[0-9]{4}-[0-9]{2}-[0-9]{2}\z') {
        [Console]::Error.WriteLine("UNUSABLE: invalid date '$dateVal' (expected YYYY-MM-DD).")
        return 2
    }

    $wtStateDisk = [System.Collections.Generic.Dictionary[string, string]]::new([System.StringComparer]::Ordinal)
    $wtDiaryDisk = [System.Collections.Generic.Dictionary[string, string]]::new([System.StringComparer]::Ordinal)
    $headDiaries = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $headCaseFold = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    $diffRes = $null
    $untrackedRes = $null

    $lsHead = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-tree', '-z', '--name-only', $BeforeRevArg, 'ai/daily-checkpoints/')
    if ($lsHead.ExitCode -ne 0) {
        [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($lsHead.Stderr.Trim())).")
        return 2
    }
    foreach ($p in ($lsHead.StdoutUtf8 -split "`0")) {
        if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') {
            [void]$headDiaries.Add($p)
            [void]$headCaseFold.Add($p)
        }
    }

    if (Test-OrdEq $AfterRevArg 'WORKTREE') {

        $diffRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'diff', '-z', '--no-renames', '--name-only', $BeforeRevArg, '--', 'ai/daily-checkpoints/')
        if ($diffRes.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($diffRes.Stderr.Trim())).")
            return 2
        }
        $untrackedRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-files', '-z', '--others', '--exclude-standard', '--', 'ai/daily-checkpoints/')
        if ($untrackedRes.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($untrackedRes.Stderr.Trim())).")
            return 2
        }
        $cachedRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-files', '-z', '--cached', '--', 'ai/daily-checkpoints/')
        if ($cachedRes.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($cachedRes.Stderr.Trim())).")
            return 2
        }

        $icRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('config', '--bool', '--get', 'core.ignorecase')
        if ($icRes.ExitCode -gt 1) {
            [Console]::Error.WriteLine("UNUSABLE: git config probe failed ($($icRes.Stderr.Trim())).")
            return 2
        }
        $ignoreCase = ($icRes.ExitCode -eq 0) -and (Test-OrdEq $icRes.StdoutUtf8.Trim() 'true')
        $visComparer = if ($ignoreCase) { [System.StringComparer]::OrdinalIgnoreCase } else { [System.StringComparer]::Ordinal }
        $visiblePaths = [System.Collections.Generic.HashSet[string]]::new($visComparer)
        foreach ($p in $headDiaries) { [void]$visiblePaths.Add($p) }
        foreach ($p in ($cachedRes.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$visiblePaths.Add($p) }
        }
        foreach ($p in ($untrackedRes.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$visiblePaths.Add($p) }
        }

        $wtAiRes = Get-ExactSubdirSafe -ParentDir $RepoDir -ExactName 'ai'
        if (-not $wtAiRes.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: failed to enumerate repository root ($($wtAiRes.Error)).")
            return 2
        }
        $wtStateRes = Get-ExactSubdirSafe -ParentDir $wtAiRes.Path -ExactName 'state'
        if (-not $wtStateRes.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/ ($($wtStateRes.Error)).")
            return 2
        }
        if ($null -ne $wtStateRes.Path) {
            $wtStateFilesRes = Get-MdFilesSafe -DirPath $wtStateRes.Path
            if (-not $wtStateFilesRes.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/state/ ($($wtStateFilesRes.Error)).")
                return 2
            }
            foreach ($fi in $wtStateFilesRes.Files) {
                $wtStateDisk["ai/state/$($fi.Name)"] = $fi.FullName
            }
        }
        $wtCpRes = Get-ExactSubdirSafe -ParentDir $wtAiRes.Path -ExactName 'daily-checkpoints'
        if (-not $wtCpRes.Ok) {
            [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/ ($($wtCpRes.Error)).")
            return 2
        }
        if ($null -ne $wtCpRes.Path) {
            $wtCpFilesRes = Get-MdFilesSafe -DirPath $wtCpRes.Path
            if (-not $wtCpFilesRes.Ok) {
                [Console]::Error.WriteLine("UNUSABLE: failed to enumerate ai/daily-checkpoints/ ($($wtCpFilesRes.Error)).")
                return 2
            }
            foreach ($fi in $wtCpFilesRes.Files) {
                $relP = "ai/daily-checkpoints/$($fi.Name)"
                if ($visiblePaths.Contains($relP)) {
                    $wtDiaryDisk[$relP] = $fi.FullName
                }
            }
        }
    }

    if ([string]::IsNullOrEmpty($dateVal)) {
        $dates = [System.Collections.Generic.List[string]]::new()
        if (Test-OrdEq $AfterRevArg 'WORKTREE') {
            foreach ($k in $wtDiaryDisk.Keys) {
                $leaf = Split-Path -Leaf $k
                if ($leaf -cmatch '\A([0-9]{4}-[0-9]{2}-[0-9]{2})\.md\z') {
                    $dates.Add($Matches[1])
                }
            }
        } else {
            $lsRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-tree', '-z', '--name-only', $AfterRevArg, 'ai/daily-checkpoints/')
            if ($lsRes.ExitCode -ne 0) {
                [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($lsRes.Stderr.Trim())).")
                return 2
            }
            foreach ($entry in ($lsRes.StdoutUtf8 -split "`0")) {
                if ([string]::IsNullOrEmpty($entry)) { continue }
                $leaf = Split-Path -Leaf $entry
                if ($leaf -cmatch '\A([0-9]{4}-[0-9]{2}-[0-9]{2})\.md\z') {
                    $dates.Add($Matches[1])
                }
            }
        }
        if ($dates.Count -gt 0) {
            $sortedDates = Get-OrdinalSorted -Items ([string[]]@($dates))
            $dateVal = $sortedDates[$sortedDates.Count - 1]
        } else {
            $dateVal = (Get-Date).ToString('yyyy-MM-dd')
        }
    }

    $bBlobs = [System.Collections.Generic.Dictionary[string, byte[]]]::new([System.StringComparer]::Ordinal)
    $aBlobs = [System.Collections.Generic.Dictionary[string, byte[]]]::new([System.StringComparer]::Ordinal)

    $beforeStateTree = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $lsBeforeState = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-tree', '-z', '--name-only', $BeforeRevArg, 'ai/state/')
    if ($lsBeforeState.ExitCode -ne 0) {
        [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($lsBeforeState.Stderr.Trim())).")
        return 2
    }
    foreach ($p in ($lsBeforeState.StdoutUtf8 -split "`0")) {
        if (-not [string]::IsNullOrEmpty($p)) { [void]$beforeStateTree.Add($p) }
    }

    $afterStateTree = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    $afterDiaryTree = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    if (-not (Test-OrdEq $AfterRevArg 'WORKTREE')) {
        $lsAfterState = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-tree', '-z', '--name-only', $AfterRevArg, 'ai/state/')
        if ($lsAfterState.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($lsAfterState.Stderr.Trim())).")
            return 2
        }
        foreach ($p in ($lsAfterState.StdoutUtf8 -split "`0")) {
            if (-not [string]::IsNullOrEmpty($p)) { [void]$afterStateTree.Add($p) }
        }
        $lsAfterDiary = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'ls-tree', '-z', '--name-only', $AfterRevArg, 'ai/daily-checkpoints/')
        if ($lsAfterDiary.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($lsAfterDiary.Stderr.Trim())).")
            return 2
        }
        foreach ($p in ($lsAfterDiary.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$afterDiaryTree.Add($p) }
        }
    }

    foreach ($sf in @('context.md', 'progress.md', 'next-steps.md')) {
        $sk = "ai/state/$sf"
        if ($beforeStateTree.Contains($sk)) {
            $bShow = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('show', "${BeforeRevArg}:$sk")
            if ($bShow.ExitCode -ne 0) {
                [Console]::Error.WriteLine("UNUSABLE: failed to read ${BeforeRevArg}:$sk ($($bShow.Stderr.Trim())).")
                return 2
            }
            $bBlobs[$sk] = $bShow.StdoutBytes
        }
        if (Test-OrdEq $AfterRevArg 'WORKTREE') {
            if ($wtStateDisk.ContainsKey($sk)) {
                $rdS = Read-FileBytesSafe -Path $wtStateDisk[$sk] -Label $sk
                if (-not $rdS.Ok) {
                    [Console]::Error.WriteLine("UNUSABLE: failed to read $sk ($($rdS.Error)).")
                    return 2
                }
                $aBlobs[$sk] = $rdS.Bytes
            }
        } else {
            if ($afterStateTree.Contains($sk)) {
                $aShow = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('show', "${AfterRevArg}:$sk")
                if ($aShow.ExitCode -ne 0) {
                    [Console]::Error.WriteLine("UNUSABLE: failed to read ${AfterRevArg}:$sk ($($aShow.Stderr.Trim())).")
                    return 2
                }
                $aBlobs[$sk] = $aShow.StdoutBytes
            }
        }
    }

    $diarySet = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::Ordinal)
    if (Test-OrdEq $AfterRevArg 'WORKTREE') {
        foreach ($p in ($diffRes.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$diarySet.Add($p) }
        }
        foreach ($p in ($untrackedRes.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$diarySet.Add($p) }
        }
        foreach ($p in $headDiaries) {
            [void]$diarySet.Add($p)
        }
        foreach ($p in $wtDiaryDisk.Keys) {
            [void]$diarySet.Add($p)
        }
    } else {
        $diffRes = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('-c', 'core.quotePath=false', 'diff', '-z', '--no-renames', '--name-only', $BeforeRevArg, $AfterRevArg, '--', 'ai/daily-checkpoints/')
        if ($diffRes.ExitCode -ne 0) {
            [Console]::Error.WriteLine("UNUSABLE: git enumeration failed ($($diffRes.Stderr.Trim())).")
            return 2
        }
        foreach ($p in ($diffRes.StdoutUtf8 -split "`0")) {
            if ($p -cmatch '\Aai/daily-checkpoints/[^/]+\.md\z') { [void]$diarySet.Add($p) }
        }
    }
    [void]$diarySet.Add("ai/daily-checkpoints/$dateVal.md")

    foreach ($dp in $diarySet) {
        if ($headDiaries.Contains($dp)) {
            $bShowD = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('show', "${BeforeRevArg}:$dp")
            if ($bShowD.ExitCode -ne 0) {
                [Console]::Error.WriteLine("UNUSABLE: failed to read ${BeforeRevArg}:$dp ($($bShowD.Stderr.Trim())).")
                return 2
            }
            $bBlobs[$dp] = $bShowD.StdoutBytes
        }
        if (Test-OrdEq $AfterRevArg 'WORKTREE') {
            if ($wtDiaryDisk.ContainsKey($dp)) {
                $rdD = Read-FileBytesSafe -Path $wtDiaryDisk[$dp] -Label $dp
                if (-not $rdD.Ok) {
                    [Console]::Error.WriteLine("UNUSABLE: failed to read $dp ($($rdD.Error)).")
                    return 2
                }
                $aBlobs[$dp] = $rdD.Bytes
            }
        } else {
            if ($afterDiaryTree.Contains($dp)) {
                $aShowD = Invoke-GitRaw -RepoDir $RepoDir -GitArgs @('show', "${AfterRevArg}:$dp")
                if ($aShowD.ExitCode -ne 0) {
                    [Console]::Error.WriteLine("UNUSABLE: failed to read ${AfterRevArg}:$dp ($($aShowD.Stderr.Trim())).")
                    return 2
                }
                $aBlobs[$dp] = $aShowD.StdoutBytes
            }
        }
    }

    return (Invoke-CheckpointTransition -DateStr $dateVal -RepoDir $RepoDir -ExpectCp:$ExpectCp -BeforeBlobs $bBlobs -AfterBlobs $aBlobs)
}

# CLI dispatch
if ($Help) {
    if ($Range -or $Live -or $BeforeRev -or $AfterRev -or $Date -or $ExpectCheckpoint -or ($RemainingArgs -and $RemainingArgs.Count -gt 0)) {
        Show-Usage
        exit 2
    }
    Show-Usage
    exit 0
}

if ($RemainingArgs -and $RemainingArgs.Count -gt 0) {
    [Console]::Error.WriteLine("Unexpected positional or unknown arguments: $($RemainingArgs -join ' ')")
    Show-Usage
    exit 2
}

if ($Range -and $Live) {
    [Console]::Error.WriteLine('Cannot combine -Range and -Live.')
    Show-Usage
    exit 2
}

if ($PSBoundParameters.ContainsKey('Date') -and $Date -cnotmatch '\A[0-9]{4}-[0-9]{2}-[0-9]{2}\z') {
    [Console]::Error.WriteLine("UNUSABLE: invalid -Date '$Date' (expected YYYY-MM-DD).")
    Show-Usage
    exit 2
}

if ($Range) {
    if ([string]::IsNullOrEmpty($BeforeRev) -or [string]::IsNullOrEmpty($AfterRev)) {
        [Console]::Error.WriteLine('-Range requires -BeforeRev and -AfterRev.')
        Show-Usage
        exit 2
    }
    $rc = Invoke-GitMode -BeforeRevArg $BeforeRev -AfterRevArg $AfterRev -DateArg $Date -ExpectCp:$ExpectCheckpoint -RepoDir (Get-Location).Path
    exit $rc
}

if ($Live) {
    if (-not [string]::IsNullOrEmpty($BeforeRev) -or -not [string]::IsNullOrEmpty($AfterRev)) {
        [Console]::Error.WriteLine('-Live cannot be combined with -BeforeRev or -AfterRev.')
        Show-Usage
        exit 2
    }
    $rc = Invoke-GitMode -BeforeRevArg 'HEAD' -AfterRevArg 'WORKTREE' -DateArg $Date -ExpectCp:$ExpectCheckpoint -RepoDir (Get-Location).Path
    exit $rc
}

if ($PSBoundParameters.Count -gt 0) {
    [Console]::Error.WriteLine('Orphaned options require -Range or -Live.')
    Show-Usage
    exit 2
}

# Self-test harness (108 cases: 26 AC1 + 31 AC2 + 3 AC3 + 48 AC4)
$TmpFix = Join-Path ([System.IO.Path]::GetTempPath()) ("sa-wf-selftest-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $TmpFix | Out-Null
$TmpFixFull = [System.IO.Path]::GetFullPath($TmpFix)
$EmptyGitCfg = Join-Path $TmpFix 'empty.gitconfig'
Write-Utf8NoBom -Path $EmptyGitCfg -Text ''
$EmptyTemplateDir = Join-Path $TmpFix 'empty_template'
New-Item -ItemType Directory -Force -Path $EmptyTemplateDir | Out-Null
$GitScrubVarNames = @('GIT_DIR', 'GIT_WORK_TREE', 'GIT_INDEX_FILE', 'GIT_OBJECT_DIRECTORY', 'GIT_ALTERNATE_OBJECT_DIRECTORIES', 'GIT_COMMON_DIR', 'GIT_PREFIX', 'GIT_CONFIG_PARAMETERS', 'GIT_CONFIG_COUNT', 'GIT_CONFIG_GLOBAL', 'GIT_CONFIG_SYSTEM', 'GIT_CONFIG_NOSYSTEM', 'GIT_TEMPLATE_DIR')
$SavedGitEnv = @{}
foreach ($vn in $GitScrubVarNames) {
    $envItem = Get-Item -LiteralPath "Env:$vn" -ErrorAction SilentlyContinue
    if ($null -ne $envItem) {
        $SavedGitEnv[$vn] = $envItem.Value
        Remove-Item -LiteralPath "Env:$vn" -ErrorAction SilentlyContinue
    } else {
        $SavedGitEnv[$vn] = $null
    }
}
$env:GIT_CONFIG_GLOBAL = $EmptyGitCfg
$env:GIT_CONFIG_NOSYSTEM = '1'

try {
    function Invoke-FixtureGit([string]$RepoDir, [string[]]$GitArgs) {
        $resolvedRepo = [System.IO.Path]::GetFullPath($RepoDir)
        $prefix = $TmpFixFull.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar) + [System.IO.Path]::DirectorySeparatorChar
        if (-not $resolvedRepo.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
            throw "Refusing fixture git outside temp root: $resolvedRepo"
        }
        $isDestructive = ($GitArgs.Count -gt 0 -and ((Test-OrdEq $GitArgs[0] 'reset') -or (Test-OrdEq $GitArgs[0] 'clean') -or (Test-OrdEq $GitArgs[0] 'checkout') -or (Test-OrdEq $GitArgs[0] 'mv') -or (Test-OrdEq $GitArgs[0] 'rm')))
        if ($isDestructive) {
            $topRes = Invoke-GitRaw -RepoDir $resolvedRepo -GitArgs @('rev-parse', '--show-toplevel') -ClearGitEnv -GlobalGitConfigPath $EmptyGitCfg
            if ($topRes.ExitCode -ne 0) {
                throw "Fixture repo check failed for ${resolvedRepo}: $($topRes.Stderr)"
            }
            $topFull = [System.IO.Path]::GetFullPath($topRes.StdoutUtf8.Trim())
            if (-not $topFull.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
                throw "Refusing destructive git on non-fixture toplevel: $topFull"
            }
        }
        $res = Invoke-GitRaw -RepoDir $resolvedRepo -GitArgs $GitArgs -ClearGitEnv -GlobalGitConfigPath $EmptyGitCfg
        if ($res.ExitCode -ne 0) {
            throw "Fixture git ($($GitArgs -join ' ')) failed in $resolvedRepo (rc=$($res.ExitCode)): $($res.Stderr)"
        }
        return $res
    }

    function New-FixtureRepo([string]$RepoPath) {
        New-Item -ItemType Directory -Force -Path (Join-Path (Join-Path $RepoPath 'ai') 'state'), (Join-Path (Join-Path $RepoPath 'ai') 'daily-checkpoints') | Out-Null
        $null = Invoke-FixtureGit -RepoDir $RepoPath -GitArgs @('init', '-q', "--template=$EmptyTemplateDir")
        $null = Invoke-FixtureGit -RepoDir $RepoPath -GitArgs @('config', 'user.name', 'Test User')
        $null = Invoke-FixtureGit -RepoDir $RepoPath -GitArgs @('config', 'user.email', 'test@example.com')
    }

    function Get-CanonicalHeader([string]$Type, [string]$PolicyPath = $PolicyFile) {
        $start = "<!-- STATE-FILE-HEADER: $Type START -->"
        $end = "<!-- STATE-FILE-HEADER: $Type END -->"
        $lines = Get-NormalizedLines -Path $PolicyPath
        $capturing = $false
        $buf = [System.Collections.Generic.List[string]]::new()
        foreach ($ln in $lines) {
            if (Test-OrdEq $ln $start) { $capturing = $true }
            if ($capturing) { $buf.Add($ln) }
            if ($capturing -and (Test-OrdEq $ln $end)) { break }
        }
        return ($buf -join "`n") + "`n"
    }

    $HdrCtx = Get-CanonicalHeader -Type 'context.md'
    $HdrPrg = Get-CanonicalHeader -Type 'progress.md'
    $HdrNxt = Get-CanonicalHeader -Type 'next-steps.md'
    $HdrDay = Get-CanonicalHeader -Type 'daily-checkpoint'

    $GitRepo = Join-Path $TmpFix 'repo'
    New-FixtureRepo -RepoPath $GitRepo
    Write-Utf8NoBom -Path (Join-Path $GitRepo 'seed.txt') -Text "seed`n"
    $null = Invoke-FixtureGit -RepoDir $GitRepo -GitArgs @('add', 'seed.txt')
    $null = Invoke-FixtureGit -RepoDir $GitRepo -GitArgs @('commit', '-q', '-m', 'seed commit')
    $RealHash = (Invoke-FixtureGit -RepoDir $GitRepo -GitArgs @('rev-parse', '--short=7', 'HEAD')).StdoutUtf8.Trim()
    $null = Invoke-FixtureGit -RepoDir $GitRepo -GitArgs @('commit', '-q', '--allow-empty', '-m', 'second commit')
    $RealHash2 = (Invoke-FixtureGit -RepoDir $GitRepo -GitArgs @('rev-parse', '--short=7', 'HEAD')).StdoutUtf8.Trim()

    $Long310 = 'x' * 310
    $Ascii301 = 'a' * 301
    $MbChar = [char]0x00E9
    $Mb300 = ([string]$MbChar) * 300
    $Mb301 = ([string]$MbChar) * 301
    $NonBmpChar = [System.Char]::ConvertFromUtf32(0x1F600)
    $NonBmp300 = $NonBmpChar * 300
    $NonBmp301 = $NonBmpChar * 301
    $SharedPrefix = '[2026-12-10] Shared prefix item '
    $SharedA = $SharedPrefix + ('a' * 280)
    $SharedB = $SharedPrefix + ('b' * 280)

    function Write-BaseTree([string]$Root) {
        New-Item -ItemType Directory -Force -Path (Join-Path (Join-Path $Root 'ai') 'state'), (Join-Path (Join-Path $Root 'ai') 'daily-checkpoints') | Out-Null
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\context.md') -Text ($HdrCtx + "`n# Project Context`n`n## Active Working Context`n`n- **Retained long**: $Long310`n- **Retained hash**: old item with ``$RealHash`` retained.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-11-25] Old archived entry.`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\next-steps.md') -Text ($HdrNxt + "`n## Pending`n`n- Open task one.`n- Open task two.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n")
    }

    function Write-GoodAfterTree([string]$Root) {
        New-Item -ItemType Directory -Force -Path (Join-Path (Join-Path $Root 'ai') 'state'), (Join-Path (Join-Path $Root 'ai') 'daily-checkpoints') | Out-Null
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\context.md') -Text ($HdrCtx + "`n# Project Context`n`n## Active Working Context`n`n- **Retained long**: $Long310`n- **Retained hash**: old item with ``$RealHash`` retained.`n- **Condensed**: short one-liner.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n[2026-12-10] Added checkpoint work.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\state\next-steps.md') -Text ($HdrNxt + "`n## Pending`n`n- Open task two.`n- New open task.`n")
        Write-Utf8NoBom -Path (Join-Path $Root 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n[2026-11-25] Old archived entry.`n")
    }

    function Copy-Tree([string]$Src, [string]$Dst) {
        if (Test-Path -LiteralPath $Dst) { Remove-Item -LiteralPath $Dst -Recurse -Force }
        Copy-Item -LiteralPath $Src -Destination $Dst -Recurse
    }

    $script:passCnt = 0
    $script:failCnt = 0
    function Pass([string]$Msg) { Write-Output "PASS $Msg"; $script:passCnt++ }
    function Fail([string]$Msg) { Write-Output "FAIL $Msg"; $script:failCnt++ }

    function Invoke-TransitionCapture([string]$BDir, [string]$ADir, [string]$DVal, [switch]$Exp) {
        $origOut = [Console]::Out
        $origErr = [Console]::Error
        $sw = [System.IO.StringWriter]::new()
        $swErr = [System.IO.StringWriter]::new()
        $rc = 0
        try {
            [Console]::SetOut($sw)
            [Console]::SetError($swErr)
            $rc = [int](Invoke-CheckpointTransition -BeforeRoot $BDir -AfterRoot $ADir -DateStr $DVal -RepoDir $GitRepo -ExpectCp:$Exp)
        } finally {
            [Console]::SetOut($origOut)
            [Console]::SetError($origErr)
        }
        return [pscustomobject]@{ ExitCode = $rc; Output = ($sw.ToString() + $swErr.ToString()) }
    }

    function Assert-PassCase([string]$Label, [string]$BDir, [string]$ADir, [string]$DVal, [switch]$Exp) {
        $r = Invoke-TransitionCapture -BDir $BDir -ADir $ADir -DVal $DVal -Exp:$Exp
        if ($r.ExitCode -eq 0) { Pass "AC1 $Label" } else { Fail "AC1 $Label (expected 0, got $($r.ExitCode)): $($r.Output)" }
    }

    function Assert-MutantCase([string]$Id, [string]$Label, [string]$BDir, [string]$ADir, [string]$DVal, [switch]$Exp) {
        $r = Invoke-TransitionCapture -BDir $BDir -ADir $ADir -DVal $DVal -Exp:$Exp
        if ($r.ExitCode -eq 1 -and ($r.Output -cmatch [regex]::Escape("FAIL $Id "))) {
            Pass "AC2 $Id $Label"
        } else {
            Fail "AC2 $Id $Label (expected exit 1 + FAIL $Id, got $($r.ExitCode)): $($r.Output)"
        }
    }

    $BaseG = Join-Path $TmpFix 'base_good'
    $AfterG = Join-Path $TmpFix 'after_good'
    Write-BaseTree -Root $BaseG
    Write-GoodAfterTree -Root $AfterG

    # AC1: 21 control cases
    Assert-PassCase '01 good after tree' $BaseG $AfterG '2026-12-10' -Exp

    $C02 = Join-Path $TmpFix 'c02'
    Write-BaseTree -Root $C02
    $r02 = Invoke-TransitionCapture $BaseG $C02 '2026-12-10'
    if ($r02.ExitCode -eq 0 -and $r02.Output -cmatch 'no checkpoint transition') { Pass 'AC1 02 no-op without expect' } else { Fail "AC1 02 no-op (rc=$($r02.ExitCode)): $($r02.Output)" }

    $C03B = Join-Path $TmpFix 'c03_b'; $C03A = Join-Path $TmpFix 'c03_a'
    Write-BaseTree -Root $C03B; Write-BaseTree -Root $C03A
    Write-Utf8NoBom -Path (Join-Path $C03B 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-09] Entry alpha.`n[2026-12-09] Entry beta.`n")
    Write-Utf8NoBom -Path (Join-Path $C03A 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-09] Entry beta.`n[2026-12-09] Entry alpha.`n")
    Assert-PassCase '03 reorder-only repair without expect' $C03B $C03A '2026-12-10'

    $C04 = Join-Path $TmpFix 'c04'; Copy-Tree $AfterG $C04
    foreach ($f in (Get-ChildItem -LiteralPath (Join-Path $C04 'ai') -Recurse -File -Filter '*.md')) {
        $rawText = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
        $crlfText = ($rawText -split "`r?`n" | ForEach-Object { if (-not (Test-OrdEq $_ '')) { "$_   " } else { '' } }) -join "`r`n"
        Write-Utf8NoBom -Path $f.FullName -Text $crlfText
    }
    Assert-PassCase '04 CRLF and trailing whitespace' $BaseG $C04 '2026-12-10' -Exp

    $C05 = Join-Path $TmpFix 'c05'; Copy-Tree $AfterG $C05
    Write-Utf8NoBom -Path (Join-Path $C05 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C05 'ai\state\next-steps.md'))) + "- Handle literal [x] and ~~tokens~~ inside open tasks.`n")
    Assert-PassCase '05 open item with literal [x] and ~~' $BaseG $C05 '2026-12-10' -Exp
    Assert-PassCase '06 retained over-300 line equal to before' $BaseG $AfterG '2026-12-10' -Exp

    $C07 = Join-Path $TmpFix 'c07'; Copy-Tree $BaseG $C07
    $ctxBytes = [System.Text.Encoding]::UTF8.GetBytes(([System.IO.File]::ReadAllText((Join-Path $C07 'ai\state\context.md')) -replace "`n", "`r`n"))
    $bomBytes = [byte[]](0xEF, 0xBB, 0xBF) + $ctxBytes
    [System.IO.File]::WriteAllBytes((Join-Path $C07 'ai\state\context.md'), $bomBytes)
    Assert-PassCase '07 header-only normalization change' $BaseG $C07 '2026-12-10'

    $C08B = Join-Path $TmpFix 'c08_b'; $C08A = Join-Path $TmpFix 'c08_a'
    Copy-Tree $BaseG $C08B; Copy-Tree $AfterG $C08A
    Write-Utf8NoBom -Path (Join-Path $C08B 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C08B 'ai\daily-checkpoints\2026-12-10.md'))) -replace '# Daily Checkpoint 2026-12-10', '# Daily Checkpoint 2026-12-09')
    Assert-PassCase '08 header/title edit above first H2' $C08B $C08A '2026-12-10' -Exp
    Assert-PassCase '09 retained old line with real hash' $BaseG $AfterG '2026-12-10' -Exp

    $C10 = Join-Path $TmpFix 'c10'; Copy-Tree $AfterG $C10
    Write-Utf8NoBom -Path (Join-Path $C10 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C10 'ai\state\progress.md'))) + "[2026-12-10] Shipped ``v7.21.2`` with vector ``abc1234``.`n")
    Assert-PassCase '10 non-commit hex token and version' $BaseG $C10 '2026-12-10' -Exp

    $C11 = Join-Path $TmpFix 'c11'; Copy-Tree $AfterG $C11
    Write-Utf8NoBom -Path (Join-Path $C11 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C11 'ai\state\context.md'))) + "$Mb300`n")
    Assert-PassCase '11 exactly 300 multibyte chars' $BaseG $C11 '2026-12-10' -Exp

    $C12B = Join-Path $TmpFix 'c12_b'; $C12A = Join-Path $TmpFix 'c12_a'
    Copy-Tree $BaseG $C12B; Copy-Tree $AfterG $C12A
    Write-Utf8NoBom -Path (Join-Path $C12B 'ai\daily-checkpoints\2026-12-09.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09`n`n## Late work`n`n- Old entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C12A 'ai\daily-checkpoints\2026-12-09.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09`n`n## Late work`n`n- Old entry.`n`n## Midnight wrap`n`n- Added wrap.`n")
    Assert-PassCase '12 two changed diaries with headings' $C12B $C12A '2026-12-10' -Exp

    $C13B = Join-Path $TmpFix 'c13_b'; Copy-Tree $BaseG $C13B
    Remove-Item -LiteralPath (Join-Path $C13B 'ai\daily-checkpoints\2026-12-10.md')
    Assert-PassCase '13 first checkpoint of day (absent before diary)' $C13B $AfterG '2026-12-10' -Exp

    $C14 = Join-Path $TmpFix 'c14'; Copy-Tree $AfterG $C14
    Write-Utf8NoBom -Path (Join-Path $C14 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C14 'ai\state\context.md'))) + "$Ascii301`n")
    Write-Utf8NoBom -Path (Join-Path $C14 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C14 'ai\daily-checkpoints\2026-12-10.md'))) + "- Checkpoint checker accepted: CK-05 context.md | $Ascii301`n")
    Assert-PassCase '14 new 301-char line with waiver' $BaseG $C14 '2026-12-10' -Exp

    $C15 = Join-Path $TmpFix 'c15'; Copy-Tree $AfterG $C15
    $HashLine = "[2026-12-10] Referenced ``$RealHash`` test vector."
    Write-Utf8NoBom -Path (Join-Path $C15 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C15 'ai\state\progress.md'))) + "$HashLine`n")
    Write-Utf8NoBom -Path (Join-Path $C15 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C15 'ai\daily-checkpoints\2026-12-10.md'))) + "- Checkpoint checker accepted: CK-07 progress.md | $RealHash | $HashLine`n")
    Assert-PassCase '15 new real hash with waiver' $BaseG $C15 '2026-12-10' -Exp

    $C16 = Join-Path $TmpFix 'c16'; Copy-Tree $AfterG $C16
    Write-Utf8NoBom -Path (Join-Path $C16 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n- [2026-11-25] Old archived entry.`n")
    Assert-PassCase '16 bulleted archived progress entry' $BaseG $C16 '2026-12-10' -Exp

    $C17B = Join-Path $TmpFix 'c17_b'; $C17A = Join-Path $TmpFix 'c17_a'; $C18A = Join-Path $TmpFix 'c18_a'
    Copy-Tree $BaseG $C17B; Copy-Tree $AfterG $C17A; Copy-Tree $AfterG $C18A
    Write-Utf8NoBom -Path (Join-Path $C17B 'ai\state\progress.md') -Text ($HdrPrg + "`n- [2026-11-25] Overlap entry.`n[2026-11-25] Overlap entry.`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C17A 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n- - [2026-11-25] Overlap entry.`n- [2026-11-25] Overlap entry.`n")
    Assert-PassCase '17 overlapping bulleted archive matching' $C17B $C17A '2026-12-10' -Exp
    Write-Utf8NoBom -Path (Join-Path $C18A 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n- [2026-11-25] Overlap entry.`n- - [2026-11-25] Overlap entry.`n")
    Assert-PassCase '18 overlapping bulleted archive matching (reversed order)' $C17B $C18A '2026-12-10' -Exp

    $C19Shape = Join-Path $TmpFix 'c19_shape'; Copy-Tree $AfterG $C19Shape
    $c19Diary = Join-Path $C19Shape 'ai\daily-checkpoints\2026-12-10.md'
    Write-Utf8NoBom -Path $c19Diary -Text (([System.IO.File]::ReadAllText($c19Diary)) + "`n## Archived progress entries (>14 days)`n`n[2026-11-20] $Long310`n`n## Condensed originals`n`n- $Long310`n`n## Short follow-up checkpoint`n`n- Short bullet.`n- Checkpoint checker accepted: CK-05 context.md | $Long310`n")
    Assert-PassCase '19b long exempt sections and waiver line' $BaseG $C19Shape '2026-12-10' -Exp

    $C20Shape = Join-Path $TmpFix 'c20_shape'; Copy-Tree $AfterG $C20Shape
    $c20Diary = Join-Path $C20Shape 'ai\daily-checkpoints\2026-12-10.md'
    Write-Utf8NoBom -Path $c20Diary -Text (([System.IO.File]::ReadAllText($c20Diary)) + "`n## Fenced example checkpoint`n`n- Short bullet.`n`n```````n## Next steps`n~~~`n## Archived progress entries`n```````n`n- $Ascii301`n")
    $r20 = Invoke-TransitionCapture -BDir $BaseG -ADir $C20Shape -DVal '2026-12-10' -Exp
    if (($r20.Output -cmatch 'FAIL CK-09') ) { Fail "AC1 20 fenced headings must not trigger CK-09: $($r20.Output)" }
    elseif ($r20.Output -cmatch 'FAIL CK-08') { Pass 'AC1 20 fenced archive heading does not exempt a later long line' }
    else { Fail "AC1 20 expected CK-08 for the long line after the fence: $($r20.Output)" }

    $C19 = Join-Path $TmpFix 'c19'; Copy-Tree $AfterG $C19
    Write-Utf8NoBom -Path (Join-Path $C19 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C19 'ai\state\context.md'))) + "$NonBmp300`n")
    Assert-PassCase '19 exactly 300 non-BMP runes (600 UTF-16 code units)' $BaseG $C19 '2026-12-10' -Exp

    $CrlfPolicy = Join-Path $TmpFix 'crlf_policy.md'
    Write-Utf8NoBom -Path $CrlfPolicy -Text (([System.IO.File]::ReadAllText($PolicyFile)) -replace "`r?`n", "`r`n")
    if (Test-OrdEq (Get-CanonicalHeader -Type 'context.md' -PolicyPath $CrlfPolicy) $HdrCtx) {
        Pass 'AC1 20 CRLF policy header extraction matches'
    } else {
        Fail 'AC1 20 CRLF policy header extraction failed'
    }

    $C21B = Join-Path $TmpFix 'c21_b'; $C21A = Join-Path $TmpFix 'c21_a'
    Write-BaseTree -Root $C21B; Write-GoodAfterTree -Root $C21A
    Write-Utf8NoBom -Path (Join-Path $C21B 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-02-30] Calendar-edge entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C21A 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-02-30] Calendar-edge entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C21A 'ai\daily-checkpoints\2026-03-16.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-03-16`n`n## Edge`n`n- Kept.`n")
    Assert-PassCase '21 [2026-02-30] calendar-arithmetic parity' $C21B $C21A '2026-03-16' -Exp

    $C22B = Join-Path $TmpFix 'c22_b'; $C22A = Join-Path $TmpFix 'c22_a'
    Write-BaseTree -Root $C22B; Write-GoodAfterTree -Root $C22A
    Write-Utf8NoBom -Path (Join-Path $C22B 'ai\state\progress.md') -Text ($HdrPrg + "`n[0000-02-28] Year-zero boundary entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C22A 'ai\state\progress.md') -Text ($HdrPrg + "`n[0000-02-28] Year-zero boundary entry.`n")
    Write-Utf8NoBom -Path (Join-Path $C22A 'ai\daily-checkpoints\0000-03-14.md') -Text ($HdrDay + "`n# Daily Checkpoint 0000-03-14`n`n## Edge`n`n- Kept.`n")
    Assert-PassCase '22 year-0000 truncation parity (0000-02-28 vs 0000-03-14)' $C22B $C22A '0000-03-14' -Exp

    $C23B = Join-Path $TmpFix 'c23_b'; $C23A = Join-Path $TmpFix 'c23_a'
    Write-BaseTree -Root $C23B; Write-BaseTree -Root $C23A
    Write-Utf8NoBom -Path (Join-Path $C23B 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C23B 'ai\state\context.md'))) + "TrailingLine`n")
    Write-Utf8NoBom -Path (Join-Path $C23A 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C23A 'ai\state\context.md'))) + "TrailingLine`t `r`n")
    Assert-PassCase '23 CRLF with trailing tab and space parity' $C23B $C23A '2026-12-10'

    $C24 = Join-Path $TmpFix 'c24'; Copy-Tree $AfterG $C24
    Write-Utf8NoBom -Path (Join-Path $C24 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $C24 'ai\state\progress.md'))) + "[2026-12-10] Adjacent ``abc``$RealHash`` token.`n")
    Assert-PassCase '24 CK-07 adjacent short backticked token does not hijack closing backtick' $BaseG $C24 '2026-12-10' -Exp

    # AC2: 29 mutant assertions
    $M01 = Join-Path $TmpFix 'm01'; Copy-Tree $AfterG $M01
    Write-Utf8NoBom -Path (Join-Path $M01 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-09] Second surviving entry.`n[2026-12-10] Added checkpoint work.`n")
    Assert-MutantCase 'CK-01' '01 dropped entry' $BaseG $M01 '2026-12-10' -Exp

    $M02 = Join-Path $TmpFix 'm02'; Copy-Tree $AfterG $M02
    Write-Utf8NoBom -Path (Join-Path $M02 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M02 'ai\state\progress.md'))) -replace 'Recent surviving entry', 'Rewritten surviving entry')
    Assert-MutantCase 'CK-01' '02 rewritten entry' $BaseG $M02 '2026-12-10' -Exp

    $M03B = Join-Path $TmpFix 'm03_b'; $M03A = Join-Path $TmpFix 'm03_a'
    Copy-Tree $BaseG $M03B; Copy-Tree $AfterG $M03A
    Write-Utf8NoBom -Path (Join-Path $M03B 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M03B 'ai\state\progress.md'))) + "[2026-12-08] Already in old diary.`n")
    Write-Utf8NoBom -Path (Join-Path $M03B 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M03B 'ai\daily-checkpoints\2026-12-10.md'))) + "[2026-12-08] Already in old diary.`n")
    Write-Utf8NoBom -Path (Join-Path $M03A 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n[2026-12-08] Already in old diary.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n[2026-11-25] Old archived entry.`n")
    Assert-MutantCase 'CK-01' '03 entry exists only in old diary' $M03B $M03A '2026-12-10' -Exp

    $M04 = Join-Path $TmpFix 'm04'; Copy-Tree $AfterG $M04
    Write-Utf8NoBom -Path (Join-Path $M04 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-10] New entry placed above.`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n")
    Assert-MutantCase 'CK-02' '04 new entry placed above older' $BaseG $M04 '2026-12-10' -Exp

    $M05 = Join-Path $TmpFix 'm05'; Copy-Tree $AfterG $M05
    Write-Utf8NoBom -Path (Join-Path $M05 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M05 'ai\state\progress.md'))) + "[2026-12-07] Tail entry dated earlier.`n")
    Assert-MutantCase 'CK-02' '05 tail entry earlier than predecessor' $BaseG $M05 '2026-12-10' -Exp

    $M06 = Join-Path $TmpFix 'm06'; Copy-Tree $AfterG $M06
    Write-Utf8NoBom -Path (Join-Path $M06 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-11-25] Fifteen-day-old entry kept.`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n[2026-12-10] Added checkpoint work.`n")
    Assert-MutantCase 'CK-03' '06 entry 15 days old' $BaseG $M06 '2026-12-10' -Exp

    $M07 = Join-Path $TmpFix 'm07'; Copy-Tree $AfterG $M07
    Write-Utf8NoBom -Path (Join-Path $M07 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M07 'ai\state\next-steps.md'))) + "- [x] Finished item left in backlog.`n")
    Assert-MutantCase 'CK-04' '07 new ticked item' $BaseG $M07 '2026-12-10' -Exp

    $M08 = Join-Path $TmpFix 'm08'; Copy-Tree $AfterG $M08
    Write-Utf8NoBom -Path (Join-Path $M08 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M08 'ai\state\next-steps.md'))) + "- ~~Struck item left in backlog.~~`n")
    Assert-MutantCase 'CK-04' '08 new struck-through item' $BaseG $M08 '2026-12-10' -Exp

    $M09B = Join-Path $TmpFix 'm09_b'; $M09A = Join-Path $TmpFix 'm09_a'
    Copy-Tree $BaseG $M09B; Copy-Tree $AfterG $M09A
    Write-Utf8NoBom -Path (Join-Path $M09B 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M09B 'ai\state\next-steps.md'))) + "- [x] Pre-existing ticked item.`n")
    Write-Utf8NoBom -Path (Join-Path $M09A 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M09A 'ai\state\next-steps.md'))) + "- [x] Pre-existing ticked item.`n")
    Assert-MutantCase 'CK-04' '09 ticked item left over from before' $M09B $M09A '2026-12-10' -Exp

    $M10 = Join-Path $TmpFix 'm10'; Copy-Tree $AfterG $M10
    Write-Utf8NoBom -Path (Join-Path $M10 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M10 'ai\state\context.md'))) + "$Ascii301`n")
    Assert-MutantCase 'CK-05' '10 new 301 ASCII chars' $BaseG $M10 '2026-12-10' -Exp

    $M11 = Join-Path $TmpFix 'm11'; Copy-Tree $AfterG $M11
    Write-Utf8NoBom -Path (Join-Path $M11 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M11 'ai\state\context.md'))) + "$Mb301`n")
    Assert-MutantCase 'CK-05' '11 new 301 multibyte chars' $BaseG $M11 '2026-12-10' -Exp

    $M12 = Join-Path $TmpFix 'm12'; Copy-Tree $AfterG $M12
    Write-Utf8NoBom -Path (Join-Path $M12 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M12 'ai\state\context.md'))) + "$Ascii301`n")
    Write-Utf8NoBom -Path (Join-Path $M12 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M12 'ai\daily-checkpoints\2026-12-10.md'))) + "- Original: $Ascii301`n")
    Assert-MutantCase 'CK-05' '12 301-char line copied to diary (not waiver)' $BaseG $M12 '2026-12-10' -Exp

    $M13 = Join-Path $TmpFix 'm13'; Copy-Tree $AfterG $M13
    Write-Utf8NoBom -Path (Join-Path $M13 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M13 'ai\state\progress.md'))) + "$SharedA`n$SharedB`n")
    Write-Utf8NoBom -Path (Join-Path $M13 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M13 'ai\daily-checkpoints\2026-12-10.md'))) + "- Checkpoint checker accepted: CK-05 progress.md | $SharedA`n")
    Assert-MutantCase 'CK-05' '13 two oversized lines sharing 30-char prefix, one waived' $BaseG $M13 '2026-12-10' -Exp

    $M14 = Join-Path $TmpFix 'm14'; Copy-Tree $AfterG $M14
    Write-Utf8NoBom -Path (Join-Path $M14 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M14 'ai\daily-checkpoints\2026-12-10.md'))) -replace '- Earlier diary entry\.', '- Edited earlier diary entry.')
    Assert-MutantCase 'CK-06' '14 edited earlier diary section' $BaseG $M14 '2026-12-10' -Exp

    $M15B = Join-Path $TmpFix 'm15_b'; $M15A = Join-Path $TmpFix 'm15_a'
    Copy-Tree $C12B $M15B; Copy-Tree $C12A $M15A
    Write-Utf8NoBom -Path (Join-Path $M15A 'ai\daily-checkpoints\2026-12-09.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M15A 'ai\daily-checkpoints\2026-12-09.md'))) -replace '- Old entry\.', '- Altered old entry.')
    Assert-MutantCase 'CK-06' '15 edited earlier section in second changed diary' $M15B $M15A '2026-12-10' -Exp

    $M16B = Join-Path $TmpFix 'm16_b'; $M16A = Join-Path $TmpFix 'm16_a'
    Copy-Tree $BaseG $M16B; Copy-Tree $BaseG $M16A
    Write-Utf8NoBom -Path (Join-Path $M16B 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M16B 'ai\state\progress.md'))) -replace '2026-11-25', '2026-11-26')
    Write-Utf8NoBom -Path (Join-Path $M16A 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M16A 'ai\state\progress.md'))) -replace '2026-11-25', '2026-11-26')
    Write-Utf8NoBom -Path (Join-Path $M16A 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M16A 'ai\state\context.md'))) + "- **Added**: new context line.`n")
    Assert-MutantCase 'CK-06' '16 changed state files with unchanged diary' $M16B $M16A '2026-12-10'

    $M17 = Join-Path $TmpFix 'm17'; Copy-Tree $M16B $M17
    Assert-MutantCase 'CK-06' '17 no-op under -ExpectCheckpoint' $M16B $M17 '2026-12-10' -Exp

    $M18 = Join-Path $TmpFix 'm18'; Copy-Tree $M16B $M18
    Write-Utf8NoBom -Path (Join-Path $M18 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M18 'ai\daily-checkpoints\2026-12-10.md'))) + "- Appended bullet without new heading.`n")
    Assert-MutantCase 'CK-06' '18 bullet appended to old section under -ExpectCheckpoint' $M16B $M18 '2026-12-10' -Exp

    $M19B = Join-Path $TmpFix 'm19_b'; $M19A = Join-Path $TmpFix 'm19_a'
    Copy-Tree $C12B $M19B; Copy-Tree $C12A $M19A
    Copy-Item -LiteralPath (Join-Path $C12B 'ai\daily-checkpoints\2026-12-10.md') -Destination (Join-Path $M19A 'ai\daily-checkpoints\2026-12-10.md') -Force
    Write-Utf8NoBom -Path (Join-Path $M19B 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M19B 'ai\state\progress.md'))) -replace '2026-11-25', '2026-11-26')
    Copy-Item -LiteralPath (Join-Path $M19B 'ai\state\progress.md') -Destination (Join-Path $M19A 'ai\state\progress.md') -Force
    Assert-MutantCase 'CK-06' '19 new heading only in older day diary under -ExpectCheckpoint' $M19B $M19A '2026-12-10' -Exp

    $M20 = Join-Path $TmpFix 'm20'; Copy-Tree $AfterG $M20
    Write-Utf8NoBom -Path (Join-Path $M20 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M20 'ai\state\progress.md'))) + "[2026-12-10] Recorded hash ``$RealHash``.`n")
    Assert-MutantCase 'CK-07' '20 backticked real commit hash in new entry' $BaseG $M20 '2026-12-10' -Exp

    $M21 = Join-Path $TmpFix 'm21'; Copy-Tree $AfterG $M21
    $HOne = "[2026-12-10] First line with ``$RealHash``."
    $HTwo = "[2026-12-10] Second line with ``$RealHash``."
    Write-Utf8NoBom -Path (Join-Path $M21 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M21 'ai\state\progress.md'))) + "$HOne`n$HTwo`n")
    Write-Utf8NoBom -Path (Join-Path $M21 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M21 'ai\daily-checkpoints\2026-12-10.md'))) + "- Checkpoint checker accepted: CK-07 progress.md | $RealHash | $HOne`n")
    Assert-MutantCase 'CK-07' '21 two lines with same hash, one waived' $BaseG $M21 '2026-12-10' -Exp

    $M22 = Join-Path $TmpFix 'm22'; Copy-Tree $AfterG $M22
    $HMix = "[2026-12-10] Mixed ``$RealHash`` and ``$RealHash2`` on one line."
    Write-Utf8NoBom -Path (Join-Path $M22 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M22 'ai\state\progress.md'))) + "$HMix`n")
    Write-Utf8NoBom -Path (Join-Path $M22 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M22 'ai\daily-checkpoints\2026-12-10.md'))) + "- Checkpoint checker accepted: CK-07 progress.md | $RealHash | $HMix`n")
    Assert-MutantCase 'CK-07' '22 one line with two resolving tokens, one waived' $BaseG $M22 '2026-12-10' -Exp

    $M27 = Join-Path $TmpFix 'm27'; Copy-Tree $AfterG $M27
    $m27Diary = Join-Path $M27 'ai\daily-checkpoints\2026-12-10.md'
    Write-Utf8NoBom -Path $m27Diary -Text (([System.IO.File]::ReadAllText($m27Diary)) + "`n## Long narrative checkpoint`n`n- $Ascii301`n")
    Assert-MutantCase 'CK-08' '27 301-char bullet in a new checkpoint section' $BaseG $M27 '2026-12-10' -Exp

    $M28 = Join-Path $TmpFix 'm28'; Copy-Tree $AfterG $M28
    $m28Diary = Join-Path $M28 'ai\daily-checkpoints\2026-12-10.md'
    Write-Utf8NoBom -Path $m28Diary -Text (([System.IO.File]::ReadAllText($m28Diary)) + "`n## Copied report checkpoint`n`n- Short bullet.`n`n### Next steps`n`n- Open task one.`n")
    Assert-MutantCase 'CK-09' '28 copied Next steps heading in a new section' $BaseG $M28 '2026-12-10' -Exp

    $MEmptyPrg = Join-Path $TmpFix 'm_empty_prg'; Copy-Tree $AfterG $MEmptyPrg
    Write-Utf8NoBom -Path (Join-Path $MEmptyPrg 'ai\state\progress.md') -Text ($HdrPrg + "`n")
    Assert-MutantCase 'CK-01' '23 deleting all progress items still caught' $BaseG $MEmptyPrg '2026-12-10' -Exp

    $MNumB = Join-Path $TmpFix 'm_num_b'; $MNumA = Join-Path $TmpFix 'm_num_a'
    Copy-Tree $BaseG $MNumB; Copy-Tree $AfterG $MNumA
    Write-Utf8NoBom -Path (Join-Path $MNumB 'ai\state\progress.md') -Text (([System.IO.File]::ReadAllText((Join-Path $MNumB 'ai\state\progress.md'))) + "1`n")
    Write-Utf8NoBom -Path (Join-Path $MNumA 'ai\daily-checkpoints\2026-12-10.md') -Text (([System.IO.File]::ReadAllText((Join-Path $MNumA 'ai\daily-checkpoints\2026-12-10.md'))) + "01`n")
    Assert-MutantCase 'CK-01' '24 numeric-looking line 1 does not match 01' $MNumB $MNumA '2026-12-10' -Exp

    $MEmptyCtxB = Join-Path $TmpFix 'm_empty_ctx_b'; $MEmptyCtxA = Join-Path $TmpFix 'm_empty_ctx_a'
    Copy-Tree $BaseG $MEmptyCtxB; Copy-Tree $AfterG $MEmptyCtxA
    Write-Utf8NoBom -Path (Join-Path $MEmptyCtxB 'ai\state\context.md') -Text ($HdrCtx + "`n# Project Context`n")
    Write-Utf8NoBom -Path (Join-Path $MEmptyCtxA 'ai\state\context.md') -Text ($HdrCtx + "`n# Project Context`n`n- $Ascii301 ``$RealHash```n")
    $rEmptyCtx = Invoke-TransitionCapture $MEmptyCtxB $MEmptyCtxA '2026-12-10' -Exp
    if ($rEmptyCtx.ExitCode -eq 1 -and ($rEmptyCtx.Output -cmatch 'FAIL CK-05 ') -and ($rEmptyCtx.Output -cmatch 'FAIL CK-07 ')) {
        Pass 'AC2 25 empty before context still catches CK-05 and CK-07'
    } else {
        Fail "AC2 25 empty before context (rc=$($rEmptyCtx.ExitCode)): $($rEmptyCtx.Output)"
    }

    $M26 = Join-Path $TmpFix 'm26'; Copy-Tree $AfterG $M26
    Write-Utf8NoBom -Path (Join-Path $M26 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M26 'ai\state\context.md'))) + "$NonBmp301`n")
    Assert-MutantCase 'CK-05' '26 new 301 non-BMP runes' $BaseG $M26 '2026-12-10' -Exp

    $NfdLine = "[2026-11-25] Cafe$([char]0x0065)$([char]0x0301) old entry."
    $NfcLine = "[2026-11-25] Cafe$([char]0x00E9) old entry."
    $M27B = Join-Path $TmpFix 'm27_b'; $M27A = Join-Path $TmpFix 'm27_a'
    Copy-Tree $BaseG $M27B; Copy-Tree $AfterG $M27A
    Write-Utf8NoBom -Path (Join-Path $M27B 'ai\state\progress.md') -Text ($HdrPrg + "`n$NfdLine`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n")
    Write-Utf8NoBom -Path (Join-Path $M27A 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n- $NfcLine`n")
    Assert-MutantCase 'CK-01' '27 NFD removed progress line does not match NFC diary line' $M27B $M27A '2026-12-10' -Exp

    $M28B = Join-Path $TmpFix 'm28_b'; $M28A = Join-Path $TmpFix 'm28_a'
    Copy-Tree $BaseG $M28B; Copy-Tree $AfterG $M28A
    Write-Utf8NoBom -Path (Join-Path $M28B 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier e$([char]0x0301) entry.`n")
    Write-Utf8NoBom -Path (Join-Path $M28A 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier $([char]0x00E9) entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n`n### Archived progress entries (>14 days)`n`n[2026-11-25] Old archived entry.`n")
    Assert-MutantCase 'CK-06' '28 NFD-to-NFC diary edit caught by ordinal prefix check' $M28B $M28A '2026-12-10' -Exp

    $M29B = Join-Path $TmpFix 'm29_b'; $M29A = Join-Path $TmpFix 'm29_a'
    Write-BaseTree -Root $M29B; Write-BaseTree -Root $M29A
    Write-Utf8NoBom -Path (Join-Path $M29B 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M29B 'ai\state\context.md'))) + "EmbeddedCR`n")
    Write-Utf8NoBom -Path (Join-Path $M29A 'ai\state\context.md') -Text (([System.IO.File]::ReadAllText((Join-Path $M29A 'ai\state\context.md'))) + "Embedded`rCR`n")
    Assert-MutantCase 'CK-06' '29 embedded CR preserved identically to Bash' $M29B $M29A '2026-12-10'

    # AC3: Spec consistency (3 cases)
    if (Test-SpecConsistency -SpecPath $SpecFile -ScriptFile $ScriptPath) { Pass 'AC3 live spec matches checker IDs' } else { Fail 'AC3 live spec mismatch' }

    $BadSpec = Join-Path $TmpFix 'bad_spec.md'
    $specRaw = [System.IO.File]::ReadAllText($SpecFile)
    Write-Utf8NoBom -Path $BadSpec -Text (($specRaw -split "`n" | Where-Object { $_ -notmatch 'CK-07' }) -join "`n")
    if (-not (Test-SpecConsistency -SpecPath $BadSpec -ScriptFile $ScriptPath)) { Pass 'AC3 mismatched spec rejected' } else { Fail 'AC3 mismatched spec should fail' }

    $BadScript = Join-Path $TmpFix 'bad_script.ps1'
    $scrRaw = [System.IO.File]::ReadAllText($ScriptPath)
    Write-Utf8NoBom -Path $BadScript -Text ($scrRaw -creplace 'FAIL CK-07 ', 'FAIL CK-XX ')
    if (-not (Test-SpecConsistency -SpecPath $SpecFile -ScriptFile $BadScript)) { Pass 'AC3 drifted checker implementation rejected' } else { Fail 'AC3 drifted checker should fail' }

    # AC4: CLI & git checks (48 cases)
    $PwshExe = [System.Environment]::ProcessPath
    if ([string]::IsNullOrEmpty($PwshExe)) { $PwshExe = 'pwsh' }
    function Invoke-Cli([string]$WorkDir, [string[]]$CliArgs, [hashtable]$ExtraEnv = $null) {
        $psi = [System.Diagnostics.ProcessStartInfo]::new()
        $psi.FileName = $PwshExe
        $psi.WorkingDirectory = $WorkDir
        $psi.UseShellExecute = $false
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        foreach ($evName in $GitScrubVarNames) {
            [void]$psi.Environment.Remove($evName)
        }
        $psi.Environment['GIT_CONFIG_GLOBAL'] = $EmptyGitCfg
        $psi.Environment['GIT_CONFIG_NOSYSTEM'] = '1'
        if ($null -ne $ExtraEnv) {
            foreach ($k in $ExtraEnv.Keys) {
                $psi.Environment[[string]$k] = [string]$ExtraEnv[$k]
            }
        }
        [void]$psi.ArgumentList.Add('-NoProfile')
        [void]$psi.ArgumentList.Add('-ExecutionPolicy')
        [void]$psi.ArgumentList.Add('Bypass')
        [void]$psi.ArgumentList.Add('-File')
        [void]$psi.ArgumentList.Add($ScriptPath)
        foreach ($a in $CliArgs) { [void]$psi.ArgumentList.Add($a) }
        $proc = [System.Diagnostics.Process]::Start($psi)
        $outTask = $proc.StandardOutput.ReadToEndAsync()
        $errTask = $proc.StandardError.ReadToEndAsync()
        [System.Threading.Tasks.Task]::WaitAll(@($outTask, $errTask))
        $proc.WaitForExit()
        return [pscustomobject]@{ ExitCode = $proc.ExitCode; Output = ($outTask.Result + $errTask.Result) }
    }

    $Ac4Repo = Join-Path $TmpFix 'ac4_repo'
    New-FixtureRepo -RepoPath $Ac4Repo
    Write-BaseTree -Root $Ac4Repo
    Write-Utf8NoBom -Path (Join-Path $Ac4Repo 'ai\daily-checkpoints\2026-06-18-03.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-06-18-03`n`n## Legacy`n`n- Original.`n")
    Write-Utf8NoBom -Path (Join-Path $Ac4Repo 'ai\daily-checkpoints\2026-06-18 copy.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-06-18 copy`n`n## Spaced`n`n- Spaced entry.`n")
    $NonAsciiLeaf = "2026-06-18-caf$([char]0x00E9).md"
    Write-Utf8NoBom -Path (Join-Path (Join-Path (Join-Path $Ac4Repo 'ai') 'daily-checkpoints') $NonAsciiLeaf) -Text ($HdrDay + "`n# Daily Checkpoint 2026-06-18 cafe`n`n## Non-ASCII`n`n- Cafe entry.`n")
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('commit', '-q', '-m', 'base checkpoint')

    $ru = Invoke-Cli $Ac4Repo @('-Live')
    if ($ru.ExitCode -eq 0 -and $ru.Output -cmatch 'no checkpoint transition') { Pass 'AC4 01 unchanged -Live exits 0' } else { Fail "AC4 01 unchanged -Live (rc=$($ru.ExitCode)): $($ru.Output)" }

    $rue = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rue.ExitCode -eq 1) { Pass 'AC4 02 unchanged -Live -ExpectCheckpoint exits 1' } else { Fail "AC4 02 (rc=$($rue.ExitCode)): $($rue.Output)" }

    Write-GoodAfterTree -Root $Ac4Repo
    $rg = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rg.ExitCode -eq 0) { Pass 'AC4 03 -Live good tree exits 0' } else { Fail "AC4 03 (rc=$($rg.ExitCode)): $($rg.Output)" }

    $legP = Join-Path $Ac4Repo 'ai\daily-checkpoints\2026-06-18-03.md'
    Write-Utf8NoBom -Path $legP -Text (([System.IO.File]::ReadAllText($legP)) -replace '- Original\.', '- Modified legacy.')
    $rleg = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rleg.ExitCode -eq 1 -and $rleg.Output -cmatch 'FAIL CK-06 ') { Pass 'AC4 04 modified legacy diary exits 1 with CK-06' } else { Fail "AC4 04 (rc=$($rleg.ExitCode)): $($rleg.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('checkout', '-q', '--', 'ai/daily-checkpoints/2026-06-18-03.md')

    $spP = Join-Path $Ac4Repo 'ai\daily-checkpoints\2026-06-18 copy.md'
    Write-Utf8NoBom -Path $spP -Text (([System.IO.File]::ReadAllText($spP)) -replace '- Spaced entry\.', '- Modified spaced entry.')
    $rsp = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rsp.ExitCode -eq 1 -and $rsp.Output -cmatch 'FAIL CK-06 ') { Pass 'AC4 05 modified spaced diary exits 1 with CK-06' } else { Fail "AC4 05 (rc=$($rsp.ExitCode)): $($rsp.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('checkout', '-q', '--', 'ai/daily-checkpoints/2026-06-18 copy.md')

    $naP = Join-Path (Join-Path (Join-Path $Ac4Repo 'ai') 'daily-checkpoints') $NonAsciiLeaf
    Write-Utf8NoBom -Path $naP -Text (([System.IO.File]::ReadAllText($naP)) -replace '- Cafe entry\.', '- Modified cafe entry.')
    $rna = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rna.ExitCode -eq 1 -and $rna.Output -cmatch 'FAIL CK-06 ') { Pass 'AC4 06 modified non-ASCII diary exits 1 with CK-06' } else { Fail "AC4 06 (rc=$($rna.ExitCode)): $($rna.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('checkout', '-q', '--', "ai/daily-checkpoints/$NonAsciiLeaf")

    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('mv', 'ai/daily-checkpoints/2026-06-18-03.md', 'ai/daily-checkpoints/2026-06-18-03-renamed.md')
    $rren = Invoke-Cli $Ac4Repo @('-Live')
    if ($rren.ExitCode -eq 1 -and $rren.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 07 staged git mv rename exits 1 with CK-06' } else { Fail "AC4 07 (rc=$($rren.ExitCode)): $($rren.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('commit', '-q', '-m', 'rename diary')
    $rrren = Invoke-Cli $Ac4Repo @('-Range', '-BeforeRev', 'HEAD~1', '-AfterRev', 'HEAD')
    if ($rrren.ExitCode -eq 1 -and $rrren.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 08 committed rename via -Range exits 1 with CK-06' } else { Fail "AC4 08 (rc=$($rrren.ExitCode)): $($rrren.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('reset', '-q', '--hard', 'HEAD~1')

    Write-GoodAfterTree -Root $Ac4Repo
    Write-Utf8NoBom -Path (Join-Path $Ac4Repo 'ai\state\next-steps.md') -Text (([System.IO.File]::ReadAllText((Join-Path $Ac4Repo 'ai\state\next-steps.md'))) + "- [x] Mutant item.`n")
    $rm = Invoke-Cli $Ac4Repo @('-Live', '-ExpectCheckpoint')
    if ($rm.ExitCode -eq 1) { Pass 'AC4 09 -Live mutant exits 1' } else { Fail "AC4 09 (rc=$($rm.ExitCode)): $($rm.Output)" }

    $HlDiaryRepo = Join-Path $TmpFix 'hl_diary_repo'
    New-FixtureRepo -RepoPath $HlDiaryRepo
    Write-BaseTree -Root $HlDiaryRepo
    Write-Utf8NoBom -Path (Join-Path $HlDiaryRepo 'ai\daily-checkpoints\2026-12-10.md') -Text "# Daily Checkpoint 2026-12-10`n`n## No header`n"
    $null = Invoke-FixtureGit -RepoDir $HlDiaryRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $HlDiaryRepo -GitArgs @('commit', '-q', '-m', 'headerless diary')
    $rhld = Invoke-Cli $HlDiaryRepo @('-Live')
    if ($rhld.ExitCode -eq 2) { Pass 'AC4 10 unchanged headerless selected diary exits 2' } else { Fail "AC4 10 (rc=$($rhld.ExitCode)): $($rhld.Output)" }

    $HeaderlessRepo = Join-Path $TmpFix 'headerless_repo'
    New-FixtureRepo -RepoPath $HeaderlessRepo
    foreach ($sf in @('context.md', 'progress.md', 'next-steps.md')) {
        Write-Utf8NoBom -Path (Join-Path (Join-Path (Join-Path $HeaderlessRepo 'ai') 'state') $sf) -Text "no header`n"
    }
    $null = Invoke-FixtureGit -RepoDir $HeaderlessRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $HeaderlessRepo -GitArgs @('commit', '-q', '-m', 'headerless')
    $rhl = Invoke-Cli $HeaderlessRepo @('-Live')
    if ($rhl.ExitCode -eq 2) { Pass 'AC4 11 header-less before tree exits 2' } else { Fail "AC4 11 (rc=$($rhl.ExitCode)): $($rhl.Output)" }

    $NonGit = Join-Path $TmpFix 'non_git'; New-Item -ItemType Directory -Force -Path $NonGit | Out-Null
    $rng = Invoke-Cli $NonGit @('-Live')
    if ($rng.ExitCode -eq 2) { Pass 'AC4 12 outside git repo exits 2' } else { Fail "AC4 12 (rc=$($rng.ExitCode)): $($rng.Output)" }

    $MidRepo = Join-Path $TmpFix 'mid_repo'
    New-FixtureRepo -RepoPath $MidRepo
    Write-BaseTree -Root $MidRepo
    Write-Utf8NoBom -Path (Join-Path $MidRepo 'ai\daily-checkpoints\2026-12-09.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09`n`n## Evening`n`n- Old entry.`n")
    $null = Invoke-FixtureGit -RepoDir $MidRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $MidRepo -GitArgs @('commit', '-q', '-m', 'before midnight')
    Write-GoodAfterTree -Root $MidRepo
    Write-Utf8NoBom -Path (Join-Path $MidRepo 'ai\daily-checkpoints\2026-12-09.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09`n`n## Evening`n`n- Old entry.`n")
    $null = Invoke-FixtureGit -RepoDir $MidRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $MidRepo -GitArgs @('commit', '-q', '-m', 'after midnight')
    $rmid = Invoke-Cli $MidRepo @('-Range', '-BeforeRev', 'HEAD~1', '-AfterRev', 'HEAD', '-ExpectCheckpoint')
    if ($rmid.ExitCode -eq 0) { Pass 'AC4 13 midnight boundary -Range picks newest diary' } else { Fail "AC4 13 (rc=$($rmid.ExitCode)): $($rmid.Output)" }

    $rhelp = Invoke-Cli $Ac4Repo @('-Help')
    if ($rhelp.ExitCode -eq 0 -and $rhelp.Output -cmatch 'Usage:') { Pass 'AC4 14 -Help exits 0' } else { Fail "AC4 14 (rc=$($rhelp.ExitCode)): $($rhelp.Output)" }

    $rorph = Invoke-Cli $Ac4Repo @('-ExpectCheckpoint')
    if ($rorph.ExitCode -eq 2) { Pass 'AC4 15 orphaned -ExpectCheckpoint exits 2' } else { Fail "AC4 15 (rc=$($rorph.ExitCode)): $($rorph.Output)" }

    $rconf = Invoke-Cli $Ac4Repo @('-Range', '-Live', '-BeforeRev', 'HEAD~1', '-AfterRev', 'HEAD')
    if ($rconf.ExitCode -eq 2) { Pass 'AC4 16 -Range + -Live exits 2' } else { Fail "AC4 16 (rc=$($rconf.ExitCode)): $($rconf.Output)" }

    $rpos = Invoke-Cli $Ac4Repo @('-Range', 'HEAD~1', 'HEAD')
    if ($rpos.ExitCode -eq 2) { Pass 'AC4 17 positional -Range HEAD~1 HEAD exits 2' } else { Fail "AC4 17 (rc=$($rpos.ExitCode)): $($rpos.Output)" }

    $runk = Invoke-Cli $Ac4Repo @('unexpected-arg')
    if ($runk.ExitCode -eq 2) { Pass 'AC4 18 unknown positional arg exits 2' } else { Fail "AC4 18 (rc=$($runk.ExitCode)): $($runk.Output)" }

    $rbadDate = Invoke-Cli $Ac4Repo @('-Live', '-Date', '2026/12/10')
    if ($rbadDate.ExitCode -eq 2) { Pass 'AC4 19 malformed -Date exits 2' } else { Fail "AC4 19 (rc=$($rbadDate.ExitCode)): $($rbadDate.Output)" }

    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('reset', '-q', '--hard', 'HEAD')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('clean', '-q', '-fd')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('mv', '-f', 'ai/daily-checkpoints/2026-06-18-03.md', 'ai/daily-checkpoints/2026-06-18-03.MD')
    $rcaseLive = Invoke-Cli $Ac4Repo @('-Live')
    if ($rcaseLive.ExitCode -eq 1 -and $rcaseLive.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 20 staged case-only diary rename exits 1 with CK-06' } else { Fail "AC4 20 (rc=$($rcaseLive.ExitCode)): $($rcaseLive.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('commit', '-q', '-m', 'case-only rename diary')
    $rcaseRange = Invoke-Cli $Ac4Repo @('-Range', '-BeforeRev', 'HEAD~1', '-AfterRev', 'HEAD')
    if ($rcaseRange.ExitCode -eq 1 -and $rcaseRange.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 21 committed case-only diary rename via -Range exits 1 with CK-06' } else { Fail "AC4 21 (rc=$($rcaseRange.ExitCode)): $($rcaseRange.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('reset', '-q', '--hard', 'HEAD~1')

    $rnlDate = Invoke-Cli $Ac4Repo @('-Live', '-Date', "2026-12-10`n")
    if ($rnlDate.ExitCode -eq 2) { Pass 'AC4 22 -Date with trailing newline exits 2' } else { Fail "AC4 22 (rc=$($rnlDate.ExitCode)): $($rnlDate.Output)" }

    $nonAsciiDate = "$([char]0x0662)$([char]0x0660)$([char]0x0662)$([char]0x0666)-12-10"
    $rnaDate = Invoke-Cli $Ac4Repo @('-Live', '-Date', $nonAsciiDate)
    if ($rnaDate.ExitCode -eq 2) { Pass 'AC4 23 -Date with non-ASCII digits exits 2' } else { Fail "AC4 23 (rc=$($rnaDate.ExitCode)): $($rnaDate.Output)" }

    $IgnRepo = Join-Path $TmpFix 'ign_repo'
    New-FixtureRepo -RepoPath $IgnRepo
    Write-BaseTree -Root $IgnRepo
    Write-Utf8NoBom -Path (Join-Path $IgnRepo '.gitignore') -Text "ai/daily-checkpoints/example.local.md`n"
    $null = Invoke-FixtureGit -RepoDir $IgnRepo -GitArgs @('add', '.gitignore', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $IgnRepo -GitArgs @('commit', '-q', '-m', 'base with gitignore')
    Write-GoodAfterTree -Root $IgnRepo
    Write-Utf8NoBom -Path (Join-Path $IgnRepo 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n[2026-12-10] Added checkpoint work.`n")
    Write-Utf8NoBom -Path (Join-Path $IgnRepo 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n")
    Write-Utf8NoBom -Path (Join-Path $IgnRepo 'ai\daily-checkpoints\example.local.md') -Text ($HdrDay + "`n# Daily Checkpoint local`n`n## Ignored`n`n- [2026-11-25] Old archived entry.`n")
    $rign = Invoke-Cli $IgnRepo @('-Live', '-ExpectCheckpoint')
    if ($rign.ExitCode -eq 1 -and $rign.Output -cmatch 'FAIL CK-01 ') { Pass 'AC4 24 ignored diary does not satisfy CK-01' } else { Fail "AC4 24 (rc=$($rign.ExitCode)): $($rign.Output)" }

    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('reset', '-q', '--hard', 'HEAD')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('clean', '-q', '-fd')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('mv', 'ai/daily-checkpoints', 'ai/tmp-cp')
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('mv', 'ai/tmp-cp', 'ai/Daily-Checkpoints')
    $rdirCase = Invoke-Cli $Ac4Repo @('-Live')
    if ($rdirCase.ExitCode -eq 1 -and $rdirCase.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 25 staged case-only daily-checkpoints directory rename exits 1 with CK-06' } else { Fail "AC4 25 (rc=$($rdirCase.ExitCode)): $($rdirCase.Output)" }
    $null = Invoke-FixtureGit -RepoDir $Ac4Repo -GitArgs @('reset', '-q', '--hard', 'HEAD')

    $BadIdxRepo = Join-Path $TmpFix 'bad_idx_repo'
    New-FixtureRepo -RepoPath $BadIdxRepo
    Write-BaseTree -Root $BadIdxRepo
    $null = Invoke-FixtureGit -RepoDir $BadIdxRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $BadIdxRepo -GitArgs @('commit', '-q', '-m', 'base')
    Write-Utf8NoBom -Path (Join-Path (Join-Path $BadIdxRepo '.git') 'index') -Text 'CORRUPT-INDEX'
    $rbidx = Invoke-Cli $BadIdxRepo @('-Live')
    if ($rbidx.ExitCode -eq 2 -and $rbidx.Output -cmatch 'UNUSABLE:') { Pass 'AC4 26 corrupt git index during -Live exits 2' } else { Fail "AC4 26 (rc=$($rbidx.ExitCode)): $($rbidx.Output)" }

    $AssumeRepo = Join-Path $TmpFix 'assume_repo'
    New-FixtureRepo -RepoPath $AssumeRepo
    Write-BaseTree -Root $AssumeRepo
    Write-Utf8NoBom -Path (Join-Path $AssumeRepo 'ai\daily-checkpoints\2026-06-18-03.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-06-18-03`n`n## Legacy`n`n- Original.`n")
    $null = Invoke-FixtureGit -RepoDir $AssumeRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $AssumeRepo -GitArgs @('commit', '-q', '-m', 'base')
    $null = Invoke-FixtureGit -RepoDir $AssumeRepo -GitArgs @('update-index', '--assume-unchanged', 'ai/daily-checkpoints/2026-06-18-03.md')
    $legA = Join-Path $AssumeRepo 'ai\daily-checkpoints\2026-06-18-03.md'
    Write-Utf8NoBom -Path $legA -Text (([System.IO.File]::ReadAllText($legA)) -replace '- Original\.', '- Modified under assume-unchanged.')
    $rassume = Invoke-Cli $AssumeRepo @('-Live')
    if ($rassume.ExitCode -eq 1 -and $rassume.Output -cmatch 'FAIL CK-06 ai/daily-checkpoints/2026-06-18-03\.md:') { Pass 'AC4 27 assume-unchanged modified older diary caught by CK-06' } else { Fail "AC4 27 (rc=$($rassume.ExitCode)): $($rassume.Output)" }

    $BadBlobRepo = Join-Path $TmpFix 'bad_blob_repo'
    New-FixtureRepo -RepoPath $BadBlobRepo
    Write-BaseTree -Root $BadBlobRepo
    $null = Invoke-FixtureGit -RepoDir $BadBlobRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $BadBlobRepo -GitArgs @('commit', '-q', '-m', 'base')
    $oidRes = Invoke-FixtureGit -RepoDir $BadBlobRepo -GitArgs @('rev-parse', 'HEAD:ai/daily-checkpoints/2026-12-10.md')
    $blobOid = $oidRes.StdoutUtf8.Trim()
    $objFile = Join-Path (Join-Path (Join-Path (Join-Path $BadBlobRepo '.git') 'objects') $blobOid.Substring(0, 2)) $blobOid.Substring(2)
    if (Test-Path -LiteralPath $objFile -PathType Leaf) {
        Set-ItemProperty -LiteralPath $objFile -Name IsReadOnly -Value $false -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $objFile -Force
    }
    $rblob = Invoke-Cli $BadBlobRepo @('-Live')
    if ($rblob.ExitCode -eq 2 -and $rblob.Output -cmatch 'UNUSABLE:') { Pass 'AC4 28 missing git blob during -Live exits 2' } else { Fail "AC4 28 (rc=$($rblob.ExitCode)): $($rblob.Output)" }

    $origInvokeGitRaw = ${function:Invoke-GitRaw}
    try {
        function Invoke-GitRaw {
            param([string]$RepoDir, [string[]]$GitArgs, [string]$StdinText)
            if ($GitArgs.Count -ge 2 -and $GitArgs[0] -eq 'rev-parse' -and $GitArgs[1].StartsWith('--disambiguate=', [System.StringComparison]::Ordinal)) {
                return [pscustomobject]@{ ExitCode = 128; StdoutBytes = [byte[]]@(); StdoutUtf8 = ''; Stderr = 'simulated disambiguate failure' }
            }
            return (& $origInvokeGitRaw -RepoDir $RepoDir -GitArgs $GitArgs -StdinText $StdinText)
        }
        $rdisFail = Invoke-TransitionCapture $BaseG $M20 '2026-12-10' -Exp
        if ($rdisFail.ExitCode -eq 2 -and $rdisFail.Output -cmatch 'UNUSABLE:') { Pass 'AC4 29 CK-07 disambiguate failure exits 2' } else { Fail "AC4 29 (rc=$($rdisFail.ExitCode)): $($rdisFail.Output)" }

        function Invoke-GitRaw {
            param([string]$RepoDir, [string[]]$GitArgs, [string]$StdinText)
            if ($GitArgs.Count -ge 1 -and $GitArgs[0] -eq 'cat-file') {
                return [pscustomobject]@{ ExitCode = 128; StdoutBytes = [byte[]]@(); StdoutUtf8 = ''; Stderr = 'simulated cat-file failure' }
            }
            return (& $origInvokeGitRaw -RepoDir $RepoDir -GitArgs $GitArgs -StdinText $StdinText)
        }
        $rcatFail = Invoke-TransitionCapture $BaseG $M20 '2026-12-10' -Exp
        if ($rcatFail.ExitCode -eq 2 -and $rcatFail.Output -cmatch 'UNUSABLE:') { Pass 'AC4 30 CK-07 cat-file failure exits 2' } else { Fail "AC4 30 (rc=$($rcatFail.ExitCode)): $($rcatFail.Output)" }

        function Invoke-GitRaw {
            param([string]$RepoDir, [string[]]$GitArgs, [string]$StdinText)
            if ($GitArgs.Count -ge 2 -and $GitArgs[0] -eq 'rev-parse' -and $GitArgs[1] -eq '--is-inside-work-tree') {
                return [pscustomobject]@{ ExitCode = 128; StdoutBytes = [byte[]]@(); StdoutUtf8 = ''; Stderr = 'simulated repo probe failure' }
            }
            return (& $origInvokeGitRaw -RepoDir $RepoDir -GitArgs $GitArgs -StdinText $StdinText)
        }
        $rprobeFail = Invoke-TransitionCapture $BaseG $M20 '2026-12-10' -Exp
        if ($rprobeFail.ExitCode -eq 2 -and $rprobeFail.Output -cmatch 'UNUSABLE:') { Pass 'AC4 31 CK-07 repository probe failure exits 2' } else { Fail "AC4 31 (rc=$($rprobeFail.ExitCode)): $($rprobeFail.Output)" }
    } finally {
        ${function:Invoke-GitRaw} = $origInvokeGitRaw
    }

    function Invoke-WithLockedFile([string]$Path, [scriptblock]$Action) {
        if ($IsWindows) {
            $fs = [System.IO.File]::Open($Path, [System.IO.FileMode]::Open, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::None)
            try { & $Action } finally { $fs.Dispose() }
        } else {
            & chmod 000 $Path
            try { & $Action } finally { & chmod 644 $Path }
        }
    }

    $LockRepo = Join-Path $TmpFix 'lock_repo'
    New-FixtureRepo -RepoPath $LockRepo
    Write-BaseTree -Root $LockRepo
    $null = Invoke-FixtureGit -RepoDir $LockRepo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $LockRepo -GitArgs @('commit', '-q', '-m', 'base')

    $rlockState = Invoke-WithLockedFile -Path (Join-Path $LockRepo 'ai\state\context.md') -Action {
        Invoke-Cli $LockRepo @('-Live')
    }
    if ($rlockState.ExitCode -eq 2 -and $rlockState.Output -cmatch 'UNUSABLE:') { Pass 'AC4 32 unreadable worktree state file exits 2' } else { Fail "AC4 32 (rc=$($rlockState.ExitCode)): $($rlockState.Output)" }

    $rlockDiary = Invoke-WithLockedFile -Path (Join-Path $LockRepo 'ai\daily-checkpoints\2026-12-10.md') -Action {
        Invoke-Cli $LockRepo @('-Live')
    }
    if ($rlockDiary.ExitCode -eq 2 -and $rlockDiary.Output -cmatch 'UNUSABLE:') { Pass 'AC4 33 unreadable worktree diary file exits 2' } else { Fail "AC4 33 (rc=$($rlockDiary.ExitCode)): $($rlockDiary.Output)" }

    function Invoke-WithBrokenDir([string]$DirPath, [scriptblock]$Action) {
        if ($IsWindows) {
            $bak = "${DirPath}.bak"
            if (Test-Path -LiteralPath $bak) { Remove-Item -LiteralPath $bak -Recurse -Force }
            Move-Item -LiteralPath $DirPath -Destination $bak
            $missingTarget = Join-Path $TmpFix ('missing-' + [guid]::NewGuid().ToString('N'))
            $dummy = Join-Path $TmpFix ('dummy-' + [guid]::NewGuid().ToString('N'))
            New-Item -ItemType Directory -Force -Path $dummy | Out-Null
            $null = New-Item -ItemType Junction -Path $DirPath -Target $dummy
            Remove-Item -LiteralPath $dummy -Force
            try { & $Action } finally {
                if (Test-Path -LiteralPath $DirPath) { cmd /c rmdir "`"$DirPath`"" | Out-Null }
                Move-Item -LiteralPath $bak -Destination $DirPath
            }
        } else {
            & chmod 000 $DirPath
            try { & $Action } finally { & chmod 755 $DirPath }
        }
    }

    $rdenyState = Invoke-WithBrokenDir -DirPath (Join-Path $LockRepo 'ai\state') -Action {
        Invoke-Cli $LockRepo @('-Live')
    }
    if ($rdenyState.ExitCode -eq 2 -and $rdenyState.Output -cmatch 'UNUSABLE: failed to enumerate ai/state/') { Pass 'AC4 34 real broken/denied worktree ai/state directory exits 2' } else { Fail "AC4 34 (rc=$($rdenyState.ExitCode)): $($rdenyState.Output)" }

    $rdenyDiary = Invoke-WithBrokenDir -DirPath (Join-Path $LockRepo 'ai\daily-checkpoints') -Action {
        Invoke-Cli $LockRepo @('-Live')
    }
    if ($rdenyDiary.ExitCode -eq 2 -and $rdenyDiary.Output -cmatch 'UNUSABLE: (failed to enumerate|git enumeration failed)') { Pass 'AC4 35 real broken/denied worktree ai/daily-checkpoints directory exits 2' } else { Fail "AC4 35 (rc=$($rdenyDiary.ExitCode)): $($rdenyDiary.Output)" }

    $rdenyAi = Invoke-WithBrokenDir -DirPath (Join-Path $LockRepo 'ai') -Action {
        Invoke-Cli $LockRepo @('-Live')
    }
    if ($rdenyAi.ExitCode -eq 2 -and $rdenyAi.Output -cmatch 'UNUSABLE: (failed to enumerate|git enumeration failed)') { Pass 'AC4 36 real broken/denied worktree ai/ directory exits 2' } else { Fail "AC4 36 (rc=$($rdenyAi.ExitCode)): $($rdenyAi.Output)" }

    $BadUtf8Repo = Join-Path $TmpFix 'bad_utf8_repo'
    New-FixtureRepo -RepoPath $BadUtf8Repo
    Write-BaseTree -Root $BadUtf8Repo
    $null = Invoke-FixtureGit -RepoDir $BadUtf8Repo -GitArgs @('add', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $BadUtf8Repo -GitArgs @('commit', '-q', '-m', 'base')
    $hdrBytes = [System.IO.File]::ReadAllBytes((Join-Path $BadUtf8Repo 'ai\daily-checkpoints\2026-12-10.md'))
    [System.IO.File]::WriteAllBytes((Join-Path $BadUtf8Repo 'ai\daily-checkpoints\2026-12-10.md'), ($hdrBytes + [byte[]](0xFF, 0xFE, 0x0A)))
    $rbadUtf8 = Invoke-Cli $BadUtf8Repo @('-Live')
    if ($rbadUtf8.ExitCode -eq 2 -and $rbadUtf8.Output -cmatch 'UNUSABLE: invalid UTF-8') { Pass 'AC4 37 invalid UTF-8 bytes in diary exits 2' } else { Fail "AC4 37 (rc=$($rbadUtf8.ExitCode)): $($rbadUtf8.Output)" }

    $DirFailTree = Join-Path $TmpFix 'dir_fail_tree'
    Copy-Tree $BaseG $DirFailTree
    $rtFailState = Invoke-WithBrokenDir -DirPath (Join-Path $DirFailTree 'ai\state') -Action {
        Invoke-TransitionCapture $DirFailTree $AfterG '2026-12-10'
    }
    if ($rtFailState.ExitCode -eq 2 -and $rtFailState.Output -cmatch 'UNUSABLE: failed to enumerate ai/state/') { Pass 'AC4 38 Read-TreeToOrdinalBlobs broken/denied ai/state exits 2' } else { Fail "AC4 38 (rc=$($rtFailState.ExitCode)): $($rtFailState.Output)" }

    $rtFailAi = Invoke-WithBrokenDir -DirPath (Join-Path $DirFailTree 'ai') -Action {
        Invoke-TransitionCapture $DirFailTree $AfterG '2026-12-10'
    }
    if ($rtFailAi.ExitCode -eq 2 -and $rtFailAi.Output -cmatch 'UNUSABLE: failed to enumerate ai/') { Pass 'AC4 39 Read-TreeToOrdinalBlobs broken/denied ai/ exits 2' } else { Fail "AC4 39 (rc=$($rtFailAi.ExitCode)): $($rtFailAi.Output)" }

    $CaseIgnRepo = Join-Path $TmpFix 'case_ign_repo'
    New-FixtureRepo -RepoPath $CaseIgnRepo
    $null = Invoke-FixtureGit -RepoDir $CaseIgnRepo -GitArgs @('config', 'core.ignorecase', 'false')
    Write-BaseTree -Root $CaseIgnRepo
    Write-Utf8NoBom -Path (Join-Path $CaseIgnRepo 'ai\daily-checkpoints\2026-12-09-note.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09-note`n`n## Morning`n`n- Keep.`n")
    Write-Utf8NoBom -Path (Join-Path $CaseIgnRepo '.gitignore') -Text "ai/daily-checkpoints/2026-12-09-NOTE.md`n"
    $null = Invoke-FixtureGit -RepoDir $CaseIgnRepo -GitArgs @('add', '.gitignore', 'ai/')
    $null = Invoke-FixtureGit -RepoDir $CaseIgnRepo -GitArgs @('commit', '-q', '-m', 'base')
    Write-GoodAfterTree -Root $CaseIgnRepo
    Write-Utf8NoBom -Path (Join-Path $CaseIgnRepo 'ai\state\progress.md') -Text ($HdrPrg + "`n[2026-12-08] Recent surviving entry.`n[2026-12-09] Second surviving entry.`n[2026-12-10] Added checkpoint work.`n")
    Write-Utf8NoBom -Path (Join-Path $CaseIgnRepo 'ai\daily-checkpoints\2026-12-10.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-10`n`n## Morning work`n`n- Earlier diary entry.`n`n## Afternoon checkpoint`n`n- Recorded checkpoint work.`n")
    Remove-Item -LiteralPath (Join-Path $CaseIgnRepo 'ai\daily-checkpoints\2026-12-09-note.md') -Force
    Write-Utf8NoBom -Path (Join-Path $CaseIgnRepo 'ai\daily-checkpoints\2026-12-09-NOTE.md') -Text ($HdrDay + "`n# Daily Checkpoint 2026-12-09-note`n`n## Morning`n`n- Keep.`n`n## Ignored`n`n- [2026-11-25] Old archived entry.`n")
    $rcaseIgn = Invoke-Cli $CaseIgnRepo @('-Live', '-ExpectCheckpoint')
    if ($rcaseIgn.ExitCode -eq 1 -and $rcaseIgn.Output -cmatch 'FAIL CK-01 ') { Pass 'AC4 40 case-sensitive ignored diary differing in basename case excluded' } else { Fail "AC4 40 (rc=$($rcaseIgn.ExitCode)): $($rcaseIgn.Output)" }

    $emitPs1 = Join-Path $TmpFix 'emit_big.ps1'
    Write-Utf8NoBom -Path $emitPs1 -Text "[Console]::Error.Write('E' * 131072)`n[Console]::Out.Write('O' * 131072)`n"
    $bigPs1 = Join-Path $TmpFix 'big_child.ps1'
    $bigChildBody = @'
param([string]$ScriptFile, [string]$RepoPath, [string]$EmitFile)
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false, $true)
$fnSrc = [regex]::Match((Get-Content -LiteralPath $ScriptFile -Raw -Encoding UTF8), '(?ms)^function Invoke-GitRaw \{.*?^\}').Value
Invoke-Expression $fnSrc
$emitFwd = $EmitFile -replace '\\', '/'
$bigAlias = "!pwsh -NoProfile -ExecutionPolicy Bypass -File `"$emitFwd`""
$r = Invoke-GitRaw -RepoDir $RepoPath -GitArgs @('-c', "alias.bigerr=$bigAlias", 'bigerr')
if ($r.ExitCode -eq 0 -and $r.StdoutBytes.Length -eq 131072 -and $r.Stderr.Length -eq 131072) {
    exit 0
}
[Console]::Error.WriteLine("rc=$($r.ExitCode) out=$($r.StdoutBytes.Length) err=$($r.Stderr.Length) stderr=$($r.Stderr)")
exit 1
'@
    Write-Utf8NoBom -Path $bigPs1 -Text $bigChildBody
    $psiBig = [System.Diagnostics.ProcessStartInfo]::new()
    $psiBig.FileName = 'pwsh'
    $psiBig.UseShellExecute = $false
    $psiBig.RedirectStandardOutput = $true
    $psiBig.RedirectStandardError = $true
    [void]$psiBig.ArgumentList.Add('-NoProfile')
    [void]$psiBig.ArgumentList.Add('-ExecutionPolicy')
    [void]$psiBig.ArgumentList.Add('Bypass')
    [void]$psiBig.ArgumentList.Add('-File')
    [void]$psiBig.ArgumentList.Add($bigPs1)
    [void]$psiBig.ArgumentList.Add($ScriptPath)
    [void]$psiBig.ArgumentList.Add($GitRepo)
    [void]$psiBig.ArgumentList.Add($emitPs1)
    $pBig = [System.Diagnostics.Process]::Start($psiBig)
    $bOut = $pBig.StandardOutput.ReadToEndAsync()
    $bErr = $pBig.StandardError.ReadToEndAsync()
    if (-not $pBig.WaitForExit(15000)) {
        $pBig.Kill($true)
        Fail 'AC4 41 Invoke-GitRaw timed out after 15s (pipe deadlock)'
    } else {
        [System.Threading.Tasks.Task]::WaitAll(@($bOut, $bErr))
        if ($pBig.ExitCode -eq 0) {
            Pass 'AC4 41 Invoke-GitRaw drains 128 KiB concurrent stdout and stderr within timeout'
        } else {
            Fail "AC4 41 (rc=$($pBig.ExitCode)): $($bOut.Result)$($bErr.Result)"
        }
    }

    $rHelperFiles = Invoke-WithBrokenDir -DirPath (Join-Path $DirFailTree 'ai\state') -Action {
        Get-MdFilesSafe -DirPath (Join-Path $DirFailTree 'ai\state')
    }
    if (-not $rHelperFiles.Ok -and -not [string]::IsNullOrEmpty($rHelperFiles.Error)) { Pass 'AC4 42 Get-MdFilesSafe returns Ok=false on broken/denied directory' } else { Fail 'AC4 42 Get-MdFilesSafe expected failure' }

    $rHelperSubdir = Invoke-WithBrokenDir -DirPath (Join-Path $DirFailTree 'ai') -Action {
        Get-ExactSubdirSafe -ParentDir (Join-Path $DirFailTree 'ai') -ExactName 'state'
    }
    if (-not $rHelperSubdir.Ok -and -not [string]::IsNullOrEmpty($rHelperSubdir.Error)) { Pass 'AC4 43 Get-ExactSubdirSafe returns Ok=false on broken/denied directory' } else { Fail 'AC4 43 Get-ExactSubdirSafe expected failure' }

    $null = Invoke-FixtureGit -RepoDir $CaseIgnRepo -GitArgs @('config', '--unset', 'core.ignorecase')
    $icCheck = Invoke-GitRaw -RepoDir $CaseIgnRepo -GitArgs @('config', '--bool', '--get', 'core.ignorecase') -ClearGitEnv -GlobalGitConfigPath $EmptyGitCfg
    $runsetIc = Invoke-Cli $CaseIgnRepo @('-Live', '-ExpectCheckpoint')
    if ($icCheck.ExitCode -eq 1 -and $runsetIc.ExitCode -eq 1 -and $runsetIc.Output -cmatch 'FAIL CK-01 ') { Pass 'AC4 44 unset core.ignorecase defaults to ordinal visibility exclusion' } else { Fail "AC4 44 (icRc=$($icCheck.ExitCode), rc=$($runsetIc.ExitCode)): $($runsetIc.Output)" }

    $noGitPath = Join-Path $TmpFix 'empty_path'
    New-Item -ItemType Directory -Force -Path $noGitPath | Out-Null
    $rnoGit = Invoke-Cli $Ac4Repo @('-Live') -ExtraEnv @{ PATH = $noGitPath }
    if ($rnoGit.ExitCode -eq 2 -and $rnoGit.Output -cmatch 'UNUSABLE:') { Pass 'AC4 45 missing git executable exits 2 with UNUSABLE' } else { Fail "AC4 45 (rc=$($rnoGit.ExitCode)): $($rnoGit.Output)" }

    $gpgCfg = Join-Path $TmpFix 'gpgsign.gitconfig'
    Write-Utf8NoBom -Path $gpgCfg -Text "[commit]`n`tgpgsign = true`n[gpg]`n`tprogram = /nonexistent/gpg`n"
    $GpgIsoRepo = Join-Path $TmpFix 'gpg_iso_repo'
    $origGpgGlobal = $env:GIT_CONFIG_GLOBAL
    $origGitDirEnv = $env:GIT_DIR
    $origGitWtEnv = $env:GIT_WORK_TREE
    try {
        $env:GIT_CONFIG_GLOBAL = $gpgCfg
        $env:GIT_DIR = Join-Path $Ac4Repo '.git'
        $env:GIT_WORK_TREE = $Ac4Repo
        New-FixtureRepo -RepoPath $GpgIsoRepo
        Write-BaseTree -Root $GpgIsoRepo
        $null = Invoke-FixtureGit -RepoDir $GpgIsoRepo -GitArgs @('add', 'ai/')
        $null = Invoke-FixtureGit -RepoDir $GpgIsoRepo -GitArgs @('commit', '-q', '-m', 'isolated from gpgsign and GIT_DIR')
        $rIsoNonGit = Invoke-Cli $NonGit @('-Live')
    } finally {
        if ($null -eq $origGpgGlobal) { Remove-Item Env:GIT_CONFIG_GLOBAL -ErrorAction SilentlyContinue } else { $env:GIT_CONFIG_GLOBAL = $origGpgGlobal }
        if ($null -eq $origGitDirEnv) { Remove-Item Env:GIT_DIR -ErrorAction SilentlyContinue } else { $env:GIT_DIR = $origGitDirEnv }
        if ($null -eq $origGitWtEnv) { Remove-Item Env:GIT_WORK_TREE -ErrorAction SilentlyContinue } else { $env:GIT_WORK_TREE = $origGitWtEnv }
    }
    if ($rIsoNonGit.ExitCode -eq 2) { Pass 'AC4 46 fixture setup and CLI ignore inherited GIT_DIR/GIT_WORK_TREE and commit.gpgsign=true' } else { Fail "AC4 46 (rc=$($rIsoNonGit.ExitCode)): $($rIsoNonGit.Output)" }

    $refusedOutside = $false
    try {
        $null = Invoke-FixtureGit -RepoDir $RepoRoot -GitArgs @('status')
    } catch {
        $refusedOutside = ($_.Exception.Message -cmatch 'Refusing fixture git outside temp root')
    }
    if ($refusedOutside) { Pass 'AC4 47 Invoke-FixtureGit refuses repository path outside temp root' } else { Fail 'AC4 47 Invoke-FixtureGit should refuse non-fixture path' }

    $badTmpl = Join-Path $TmpFix 'bad_template'
    $badHooks = Join-Path $badTmpl 'hooks'
    New-Item -ItemType Directory -Force -Path $badHooks | Out-Null
    Write-Utf8NoBom -Path (Join-Path $badHooks 'pre-commit') -Text "#!/bin/sh`nexit 1`n"
    if (-not $IsWindows) { & chmod +x (Join-Path $badHooks 'pre-commit') }
    $TmplIsoRepo = Join-Path $TmpFix 'tmpl_iso_repo'
    $origTmplEnv = $env:GIT_TEMPLATE_DIR
    try {
        $env:GIT_TEMPLATE_DIR = $badTmpl
        New-FixtureRepo -RepoPath $TmplIsoRepo
        Write-BaseTree -Root $TmplIsoRepo
        $null = Invoke-FixtureGit -RepoDir $TmplIsoRepo -GitArgs @('add', 'ai/')
        $null = Invoke-FixtureGit -RepoDir $TmplIsoRepo -GitArgs @('commit', '-q', '-m', 'isolated from GIT_TEMPLATE_DIR')
        $hasHook = Test-Path -LiteralPath (Join-Path (Join-Path (Join-Path $TmplIsoRepo '.git') 'hooks') 'pre-commit')
        if (-not $hasHook) { Pass 'AC4 48 fixture git init ignores inherited GIT_TEMPLATE_DIR hooks' } else { Fail 'AC4 48 pre-commit hook should not be copied into fixture repo' }
    } finally {
        if ($null -eq $origTmplEnv) { Remove-Item Env:GIT_TEMPLATE_DIR -ErrorAction SilentlyContinue } else { $env:GIT_TEMPLATE_DIR = $origTmplEnv }
    }

    Write-Output "Summary: $($script:passCnt) passed, $($script:failCnt) failed"
    if ($script:failCnt -ne 0) { exit 1 }
    exit 0
} finally {
    foreach ($vn in $GitScrubVarNames) {
        if ($null -eq $SavedGitEnv[$vn]) {
            Remove-Item -LiteralPath "Env:$vn" -ErrorAction SilentlyContinue
        } else {
            Set-Item -LiteralPath "Env:$vn" -Value $SavedGitEnv[$vn]
        }
    }
    if (Test-Path -LiteralPath $TmpFix) {
        Remove-Item -LiteralPath $TmpFix -Recurse -Force -ErrorAction SilentlyContinue
    }
}
