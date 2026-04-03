# uft-forge full install script (Windows PowerShell)
# Installs all UFT Claude skills to ~/.claude/skills/

$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/narenvivek/uft-forge.git"
$ForgeDir = "$env:USERPROFILE\.claude\forge"
$SkillsDir = "$env:USERPROFILE\.claude\skills"

Write-Host "uft-forge installer" -ForegroundColor Cyan
Write-Host "-------------------"

# Create skills directory if it doesn't exist
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

# Clone or update the forge repo
if (Test-Path "$ForgeDir\.git") {
    Write-Host "-> Updating existing forge install..."
    Push-Location $ForgeDir
    git pull --quiet
    Pop-Location
} else {
    Write-Host "-> Cloning uft-forge..."
    git clone --quiet $RepoUrl $ForgeDir
}

# Copy all skills (Windows doesn't support symlinks easily without admin)
Write-Host "-> Installing skills..."
$count = 0
Get-ChildItem "$ForgeDir\skills" -Directory | ForEach-Object {
    $packName = $_.Name
    Get-ChildItem $_.FullName -Directory | ForEach-Object {
        $skillName = $_.Name
        $target = "$SkillsDir\$skillName"
        if (Test-Path $target) { Remove-Item $target -Recurse -Force }
        Copy-Item $_.FullName $target -Recurse
        Write-Host "   OK $packName/$skillName"
        $count++
    }
}

Write-Host ""
Write-Host "Done. $count skills installed." -ForegroundColor Green
Write-Host ""
Write-Host "To update skills in the future, re-run this script."
