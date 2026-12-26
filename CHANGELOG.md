# Changelog

All notable changes are recorded here. Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [1.0.0] - 2026-12-27
### Added
- `specialist-agents` plugin: six lean subagents with explicit safety rules.
- `catalog/manifest.txt`: single source of truth for plugins, skills, CLI tools and MCP servers.
- `scripts/validate.sh` and a GitHub Actions workflow (`validate`) with a pinned action version and Dependabot updates.
- Docs: environment design, video production notes, research workflow; design record 0001 with its independent review.
- Community files: CONTRIBUTING, SECURITY, pull-request and issue templates.

### Changed
- Installer rewritten: reads the manifest, tolerates per-entry failures, adds `--review`, `--group`, `--only`, `--with-tools`, `--with-mcp`; plugins and skills install by default, tools and MCP servers are opt-in.
- Catalog regenerated from the manifest, with scanner ratings and a "considered and not included" section.
- README rewritten.
- The large third-party skill-name list moved to `docs/archive/`.

## [0.3.0]
- Added curated skills from 16 categories; removed `mastra` after trial.

## [0.2.0]
- Reorganised into `docs/` and `scripts/`; added catalog, installer and licence.

## [0.1.0]
- Initial marketplace: `astryx-design`, plus references to `hallmark` and `unslop`.
