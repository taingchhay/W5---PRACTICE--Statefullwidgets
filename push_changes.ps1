# Stages, commits (if needed), and pushes the current repo to the specified remote.
# Usage: Open PowerShell, cd to this folder and run: .\push_changes.ps1

$ErrorActionPreference = 'Stop'
$remoteUrl = 'https://github.com/taingchhay/W5---PRACTICE--Statefullwidgets.git'

try {
    $cwd = Get-Location
    Write-Host "Working directory: $cwd"

    if (-not (Test-Path -Path '.git')) {
        Write-Host 'No .git folder found — initializing repository.'
        git init
    }

    Write-Host 'Staging changes...'
    git add .

    $status = git status --porcelain
    if ([string]::IsNullOrWhiteSpace($status)) {
        Write-Host 'No changes to commit.'
    } else {
        Write-Host 'Committing changes...'
        git commit -m "Add EX4 score-cards and UI improvements"
    }

    # Configure remote
    $remotes = git remote
    if (-not ($remotes -match 'origin')) {
        Write-Host "Adding remote origin: $remoteUrl"
        git remote add origin $remoteUrl
    } else {
        Write-Host 'Remote origin already exists — setting URL to target remote.'
        git remote set-url origin $remoteUrl
    }

    # Ensure branch name is main
    git branch -M main

    Write-Host 'Pushing to origin main... You may be prompted for credentials.'
    git push -u origin main

    Write-Host 'Push completed.' -ForegroundColor Green
} catch {
    Write-Host "An error occurred: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'If the push fails due to authentication, create a GitHub Personal Access Token and use it as your password, or set up SSH keys.'
}
