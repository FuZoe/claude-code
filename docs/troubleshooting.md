# Troubleshooting

Common issues and their solutions for Claude Code CLI.

## Subscription Update Not Reflected

**Symptom:** After upgrading your Claude subscription (e.g., from Pro to Max), the CLI still shows the old subscription tier.

**Cause:** Claude Code caches authentication and subscription data locally. When your subscription changes on the server side, the cached session may still hold the old tier information.

**Solution:**

1. Log out and log back in to force a token refresh:

   ```bash
   claude logout
   claude login
   ```

2. Verify your subscription is updated:

   ```bash
   claude
   ```

   The initialization output should now show your current subscription tier.

**Platform-specific notes:**

- **Windows (PowerShell):** Run the commands above in PowerShell or Windows Terminal.
- **macOS/Linux:** Run in any terminal emulator.

## Authentication Issues

### OAuth Session Expired

**Symptom:** Claude Code returns authentication errors or prompts you to log in again unexpectedly.

**Solution:**

```bash
claude logout
claude login
```

### API Key Not Recognized

**Symptom:** Claude Code does not recognize your API key or returns `401 Unauthorized`.

**Solution:**

1. Verify your API key is set correctly:

   ```bash
   echo $ANTHROPIC_API_KEY
   ```

2. If using a configuration file, ensure the key is up to date.

3. Re-authenticate:

   ```bash
   claude logout
   claude login
   ```

## Cache and Configuration Reset

If you encounter persistent issues, you can reset the local Claude Code configuration:

```bash
# Back up your settings first
cp -r ~/.claude ~/.claude.backup

# Remove cached auth data
rm -rf ~/.claude/auth
```

Then re-authenticate with `claude login`.

## Getting More Help

- Run `/bug` within Claude Code to report issues directly.
- Visit the [official documentation](https://code.claude.com/docs/en/overview) for more details.
- Join the [Claude Developers Discord](https://anthropic.com/discord) for community support.
- File a [GitHub issue](https://github.com/anthropics/claude-code/issues) for bug reports.
