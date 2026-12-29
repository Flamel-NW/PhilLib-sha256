# Use the workspace toolchain when available, otherwise use Lake on PATH.
$ErrorActionPreference = 'Stop'
$oldPath = $env:Path
Push-Location -LiteralPath $PSScriptRoot
try {
    $version = (Get-Content -LiteralPath 'lean-toolchain' -Raw).Trim() -replace '^leanprover/lean4:v', ''
    $bin = Join-Path $PSScriptRoot ".tools/lean-$version-windows/bin"
    if (Test-Path -LiteralPath (Join-Path $bin 'lake.exe')) {
        $env:Path = $bin + [IO.Path]::PathSeparator + $env:Path
    }
    $lake = Get-Command -Name 'lake' -CommandType Application -ErrorAction Stop | Select-Object -First 1
    & $lake.Source @args
    $code = $LASTEXITCODE
} finally {
    $env:Path = $oldPath
    Pop-Location
}
exit $code
