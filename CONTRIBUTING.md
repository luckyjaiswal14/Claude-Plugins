# Contributing

This is a small personal marketplace; focused contributions are welcome.

## Adding or changing an entry
1. Check the upstream: official owner, licence, recent maintenance, and any install script. Read the skill or plugin before recommending it.
2. Edit `catalog/manifest.txt` (the installer reads it).
3. Document the entry in `docs/CATALOG.md`: source, purpose, scanner rating if you have one.
4. Run `scripts/validate.sh`. If you changed a shell script, also run `shellcheck scripts/*.sh`.
5. Open a pull request using the template.

## Authored plugins
Plugins under `plugins/` need a `.claude-plugin/plugin.json`; skills and agents need `name` and `description` frontmatter. Keep descriptions specific so triggers stay precise, and avoid duplicating roles that existing plugins already cover.

## Standards
- No secrets, personal data or local paths in any file.
- Reference third-party content; do not copy it unless its licence allows and is included.
- Prefer reversible, isolated installs and say what needs Docker, accounts, keys or large downloads.
- Do not mark something "working" unless you tested it; say what you tested.
