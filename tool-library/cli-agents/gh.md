# GitHub CLI (gh)

- **Verdict: KEEP**
- **Kind:** cli-agents
- **Date we tried it:** 2026-11-26
- **Home page:** not recorded in our files; search the project's name.
- **Licence:** MIT.

## What it does

GitHub from the command line: pull requests, merges, issues.

## What we learned

- Version 2.86.0 confirmed 2026-11-26 and signed in.
- The apt keyring missed GitHub's signing key (NO_PUBKEY), so apt couldn't update the package. Check the key before you rely on apt updates.
- **Revoking one `gho_` token logs out every login of that account (seen 2026-11-14).** As we saw it that day (re-check GitHub's docs), the GitHub CLI's tokens started with `gho_`. Revoking a leaked one didn't kill just that token: GitHub ended the CLI's whole OAuth grant for the account, so the machine's own sign-in died too. Because git signed in through the CLI, pushes, pull requests and merges all failed until the owner re-authorized a device code, about ten minutes later. Plan the re-login before you revoke. A personal access token can be revoked alone.

## Sample output

sample: none on file

If you try it, tell us what you made: open an issue.
