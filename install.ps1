# Installs the infra-advisor agent file into Kiro's agents folder, then validates it.
# The repo file holds {{KIROCREW_PYTHON}} instead of a user-specific path; this script fills it in.
# Safe to run more than once: each run overwrites the installed copy with a fresh one from the repo.
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'agents\infra-advisor.json'
$dst = Join-Path $HOME '.kiro\agents\infra-advisor.json'
$kirocrew = Join-Path $HOME '.kiro\crew\kirocrew-bin\kirocrew.exe'
$python = Join-Path $env:LOCALAPPDATA 'Programs\KiroCrew\resources\backend-dist\kirocrew-backend\python.exe'
if (-not (Test-Path $python)) { throw "Kiro Crew python not found at $python" }
$json = (Get-Content $src -Raw).Replace('{{KIROCREW_PYTHON}}', ($python -replace '\\', '\\'))
$json | ConvertFrom-Json | Out-Null
[IO.File]::WriteAllText($dst, $json)
Write-Output "Installed $dst"
& $kirocrew agent validate $dst
