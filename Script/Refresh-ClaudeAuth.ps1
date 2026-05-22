<#
.SYNOPSIS
    Force-refresh Claude Code authentication and subscription data.

.DESCRIPTION
    This script logs out of Claude Code and prompts a fresh login,
    which forces the CLI to fetch the latest subscription tier from the server.
    Useful after upgrading or changing your Claude subscription plan
    (e.g., Pro to Max).

.EXAMPLE
    .\Script\Refresh-ClaudeAuth.ps1
    Logs out and re-authenticates to refresh subscription data.
#>

[CmdletBinding()]
param()

# Check that claude CLI is available
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Error "Error: 'claude' command not found. Please install Claude Code first."
    Write-Error "See: https://code.claude.com/docs/en/setup"
    exit 1
}

Write-Host "Refreshing Claude Code authentication..."
Write-Host "This will log you out and prompt a fresh login."
Write-Host ""

try {
    & claude logout 2>$null
    Write-Host "Logged out successfully."
} catch {
    Write-Host "No active session found, proceeding to login."
}

Write-Host ""
Write-Host "Starting login - follow the prompts to re-authenticate:"
& claude login

Write-Host ""
Write-Host "Authentication refreshed. Your subscription tier should now be up to date."
