<#
.SYNOPSIS
  Bounded reachability check for a configured User AI Directory or Team AI Directory.
.DESCRIPTION
  Exit 0: reachable; 1: not reachable; 124: timeout; 2: no bounded mechanism.
  Run as a standalone script (pwsh -File or powershell -File); timeout calls [Environment]::Exit(124).
#>
param(
  [Parameter(Mandatory = $true)][string]$Path
)

$timeout = 3
if ($env:PATH_PROBE_TIMEOUT) {
  $parsed = 0
  if ([int]::TryParse($env:PATH_PROBE_TIMEOUT, [ref]$parsed) -and $parsed -gt 0) { $timeout = $parsed }
}

$ps = $null
try {
  $ps = [PowerShell]::Create()
} catch {
  Write-Error "PENDING: bounded check unavailable"
  exit 2
}

$timedOut = $false
try {
  [void]$ps.AddScript({
    param($p)
    Get-ChildItem -LiteralPath $p -Force -ErrorAction Stop | Select-Object -First 1 | Out-Null
  }).AddArgument($Path)
  $async = $ps.BeginInvoke()
  if (-not $async.AsyncWaitHandle.WaitOne($timeout * 1000)) {
    $timedOut = $true
    [void]$ps.BeginStop($null, $null)
    [Environment]::Exit(124)
  }
  [void]$ps.EndInvoke($async)
  if ($ps.HadErrors) {
    exit 1
  }
  exit 0
} catch {
  exit 1
} finally {
  if (-not $timedOut -and $ps) {
    $ps.Dispose()
  }
}
