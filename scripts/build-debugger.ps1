# Builds Passenger's debug adapter for .NET 10 into debugger/: fetches the commit the port was made on, applies
# debugger-port/net10.patch, publishes.
#   powershell -File scripts/build-debugger.ps1 [-Commit <sha>] [-Runtime win-x64]
param(
    # Passenger 0.5.9 (2026-12-22): the patch is made against it.
    [string]$Commit = '8488e20811869eb15c5bd57a0cca9989a98edae4',
    [string]$Runtime = 'win-x64'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$work = Join-Path ([IO.Path]::GetTempPath()) "passenger-$($Commit.Substring(0, 7))-$([guid]::NewGuid().ToString('N').Substring(0, 8))"
$out = Join-Path $root 'debugger'

git init --quiet $work
git -C $work fetch --quiet --depth 1 https://github.com/Zaneris/passenger $Commit
if ($LASTEXITCODE) { throw "fetching Passenger $Commit failed" }
git -C $work checkout --quiet FETCH_HEAD
try {
    git -C $work apply --whitespace=nowarn (Join-Path $root 'debugger-port\net10.patch')
    if ($LASTEXITCODE) { throw "the patch does not apply to Passenger $Commit" }
    # The .NET 10 SDK, and lock files restored afresh for net10.0. No recorder (step back debugging, Rust): the
    # extension never asks for a recording. English only: debug-l10n.js translates the English texts. An apphost
    # (Passenger.DebugAdapter.exe, which the extension starts): Passenger itself runs the .dll and makes none.
    Set-Content -Encoding utf8 (Join-Path $work 'global.json') '{ "sdk": { "version": "10.0.100", "rollForward": "latestFeature" } }'
    Get-ChildItem (Join-Path $work 'src') -Recurse -Filter packages.lock.json | Remove-Item
    if (Test-Path $out) { Remove-Item -Recurse -Force $out }
    dotnet publish (Join-Path $work 'src\Passenger.DebugAdapter\Passenger.DebugAdapter.csproj') -c Release -r $Runtime --self-contained false -o $out `
        -p:RecorderRuntime=none -p:SatelliteResourceLanguages=en -p:UseAppHost=true
    if ($LASTEXITCODE) { throw "dotnet publish failed" }
    # Passenger's own words in other languages go: .NET would pick them by Windows' language, past debug-l10n.js.
    Get-ChildItem $out -Recurse -Filter *.resources.dll | ForEach-Object { $_.Directory } | Sort-Object -Unique FullName | Remove-Item -Recurse -Force
    # Passenger's MIT licence and its notices (SharpDbg, ICorDebugSharp, ILSpy, ClrDebug...) go with its debugger.
    Copy-Item (Join-Path $work 'LICENSE') (Join-Path $out 'LICENSE.Passenger.txt')
    Copy-Item (Join-Path $work 'THIRD_PARTY_NOTICES.md') (Join-Path $out 'THIRD_PARTY_NOTICES.Passenger.md')
    Write-Host "Debugger for .NET 10 ($Runtime) in $out"
}
finally {
    Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
}
