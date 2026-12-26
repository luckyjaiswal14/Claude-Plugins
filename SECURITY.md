# Security policy

## Scope
This repository contains manifests, documentation, a shell installer and two small plugins. It does not run a service. The main risk is what the installer pulls from third parties: skills and plugins run with your agent's permissions.

## Reporting
Please report vulnerabilities (for example an installer behaviour that executes unexpected code, or a catalog entry that points at a hijacked source) privately through GitHub's "Report a vulnerability" feature on the Security tab, rather than a public issue.

## Using the installer safely
- Run `scripts/install-companions.sh --dry-run` first and read what it will execute.
- Use `--review` to see the `skills` installer's scanner prompts instead of auto-accepting.
- The catalog's scanner column is a heuristic. Read a skill before trusting it.
- Never place API keys in this repository or in chat; use environment variables or a password manager.
