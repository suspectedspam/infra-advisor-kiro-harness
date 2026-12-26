# Copies the infra-advisor agent file into Kiro's agents folder, then validates it.
# Safe to run more than once: each run overwrites the installed copy with the repo copy.
$ErrorActionPreference = 'Stop'
$src = Join-Path $PSScriptRoot 'agents\infra-advisor.json'
$dst = Join-Path $HOME '.kiro\agents\infra-advisor.json'
$kirocrew = Join-Path $HOME '.kiro\crew\kirocrew-bin\kirocrew.exe'
Get-Content $src -Raw | ConvertFrom-Json | Out-Null
Copy-Item $src $dst -Force
Write-Output "Installed $dst"
& $kirocrew agent validate $dst
