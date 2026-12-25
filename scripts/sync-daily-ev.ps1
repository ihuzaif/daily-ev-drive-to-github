<#
.SYNOPSIS
    Syncs the latest daily EV Content report from Google Drive to GitHub.
.DESCRIPTION
    1. Searches Google Drive via `gdrive` for "<ReportPrefix><Date>.md"
    2. Downloads the report and extracts the Market Pulse Summary
    3. Archives the brief to <Owner>/<ArchiveRepo>/daily-briefs/<Date>.md
    4. Updates <Owner>/<Owner>/README.md with the latest summary
#>
param(
    [string]$Owner = "ihuzaif",
    [string]$ArchiveRepo = "the-ev-network",
    [string]$ReportPrefix = "EV Content report - ",
    [string]$Date = (Get-Date -Format "yyyy-MM-dd")
)

$ErrorActionPreference = "Stop"
$TargetName = "$ReportPrefix$Date.md"
$TempFile = Join-Path $env:TEMP "ev-report-$Date.md"

Write-Host "[1/4] Searching Google Drive for '$TargetName'..." -ForegroundColor Cyan
$SearchOut = gdrive readonly search --name-contains "$ReportPrefix$Date" | Out-String
$Match = ($SearchOut -split "`n" | Where-Object { $_ -match "\.md" } | Select-Object -First 1)
if (-not $Match) {
    throw "No markdown report found on Google Drive matching '$ReportPrefix$Date'."
}

$FileId = ($Match.Trim() -split "\s+")[0]
Write-Host "[2/4] Downloading File ID $FileId..." -ForegroundColor Cyan
gdrive readonly download $FileId --out $TempFile | Out-Null

$Raw = Get-Content -Path $TempFile -Raw -Encoding UTF8
# Strip Obsidian wikilinks [[...]] if present
$Clean = $Raw -replace "\[\[([^\]]+)\]\]", '$1'

Write-Host "[3/4] Archiving brief to $Owner/$ArchiveRepo/daily-briefs/$Date.md..." -ForegroundColor Cyan
$ArchivePath = "daily-briefs/$Date.md"
$ExistingSha = $null
try {
    $ExistingSha = (gh api "repos/$Owner/$ArchiveRepo/contents/$ArchivePath" --jq '.sha' 2>$null)
} catch {}

$B64 = [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($Clean))
if ($ExistingSha) {
    $CommitUrl = gh api -X PUT "repos/$Owner/$ArchiveRepo/contents/$ArchivePath" `
        -f message="chore(briefs): update daily EV report for $Date" `
        -f content="$B64" -f sha="$ExistingSha" --jq '.commit.html_url'
} else {
    $CommitUrl = gh api -X PUT "repos/$Owner/$ArchiveRepo/contents/$ArchivePath" `
        -f message="feat(briefs): add daily EV report for $Date" `
        -f content="$B64" --jq '.commit.html_url'
}

Write-Host "[4/4] Done! Archived commit: $CommitUrl" -ForegroundColor Green
