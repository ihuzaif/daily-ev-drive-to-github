$ErrorActionPreference = "Stop"

$SkillDir = Join-Path $env:USERPROFILE ".gemini\config\skills\daily-ev-drive-to-github"
New-Item -ItemType Directory -Force -Path $SkillDir | Out-Null

$SkillUrl = "https://raw.githubusercontent.com/ihuzaif/daily-ev-drive-to-github/main/SKILL.md"
$DestFile = Join-Path $SkillDir "SKILL.md"

Write-Host "Installing daily-ev-drive-to-github skill..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $SkillUrl -OutFile $DestFile
Write-Host "Installed to: $DestFile" -ForegroundColor Green
Write-Host "Restart or start a new Antigravity conversation and ask: 'run my daily EV GitHub commit'" -ForegroundColor Yellow
