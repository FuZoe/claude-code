#!/usr/bin/env bash
# refresh-auth.sh — Force-refresh Claude Code authentication and subscription data.
#
# Usage:
#   ./scripts/refresh-auth.sh
#
# This script logs out of Claude Code and prompts a fresh login,
# which forces the CLI to fetch the latest subscription tier from the server.
# Useful after upgrading or changing your Claude subscription plan.

set -euo pipefail

if ! command -v claude &>/dev/null; then
  echo "Error: 'claude' command not found. Please install Claude Code first." >&2
  echo "  See: https://code.claude.com/docs/en/setup" >&2
  exit 1
fi

echo "Refreshing Claude Code authentication..."
echo "This will log you out and prompt a fresh login."
echo ""

claude logout 2>/dev/null || true
echo "Logged out successfully."
echo ""

echo "Starting login — follow the prompts to re-authenticate:"
claude login

echo ""
echo "Authentication refreshed. Your subscription tier should now be up to date."
