# Claude-Plugins

[![validate](https://github.com/luckyjaiswal14/Claude-Plugins/actions/workflows/validate.yml/badge.svg)](https://github.com/luckyjaiswal14/Claude-Plugins/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

A [Claude Code](https://claude.com/claude-code) plugin marketplace for design, frontend, research and engineering workflows, plus a documented, reproducible way to set up the third-party tools I use with it.

- **Two original plugins**: `specialist-agents` and `astryx-design`.
- **Two curated references**: `hallmark` and `unslop`, pulled from upstream rather than copied.
- **A manifest-driven installer** for 95 catalogued third-party plugins, skills, CLIs and MCP servers (68 manifest entries), with a dry-run mode and per-entry failure reporting.

## Quick start

```
/plugin marketplace add luckyjaiswal14/Claude-Plugins
/plugin install specialist-agents@luckyjaiswal-plugins
/plugin install astryx-design@luckyjaiswal-plugins
```

Start a new Claude Code session afterwards so the plugins load.

## Plugins in this marketplace

| Plugin | Origin | What it does |
|---|---|---|
| [`specialist-agents`](plugins/specialist-agents) | own | Six narrow subagents (architect, frontend-designer, security-auditor, research-agent, video-producer, career-assistant) with explicit safety rules |
| [`astryx-design`](plugins/astryx-design) | own | Workflow skill for building UIs with Meta's Astryx component library |
| `hallmark` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark), MIT | Design skill for pages that look designed, not generated. Referenced from upstream |
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop), CC BY 4.0 | Turns AI-looking UI into a designed interface. Referenced from upstream |

## Reproduce the full setup

`scripts/install-companions.sh` installs everything in [`catalog/manifest.txt`](catalog/manifest.txt) at user scope. Review it first:

```bash
scripts/install-companions.sh --dry-run                 # print every command, run nothing
scripts/install-companions.sh --group design            # one group only
scripts/install-companions.sh --review                  # show the skills scanner prompts
scripts/install-companions.sh --with-tools --with-mcp   # also CLIs (uv) and MCP servers
```

Groups: engineering, design, testing, security, research, business, productivity, video. Plugins and skills install by default; CLI tools and MCP servers are opt-in. The script needs the `claude` CLI and Node.js (and `uv` with `--with-tools`). It reports which entries failed instead of stopping at the first error.

## What is in the catalog

[docs/CATALOG.md](docs/CATALOG.md) lists every entry with its source, purpose and the installer scanner's rating. It also records what was considered and deliberately left out (account-bound services, heavy local models, overlapping duplicates).

## Repository layout

```
.claude-plugin/marketplace.json   marketplace definition
plugins/
  specialist-agents/              original plugin: six subagents
  astryx-design/                  original plugin: Astryx workflow skill
catalog/manifest.txt              source of truth for the installer and CI checks
scripts/
  install-companions.sh           manifest-driven installer
  validate.sh                     repository checks (also run in CI)
docs/
  CATALOG.md                      every entry, grouped, with ratings
  environment-design.md           how the pieces fit and the rules for keeping them healthy
  research-workflow.md            read-only research procedure
  web-design-workflow.md          design workflow checklist
  video-production.md             what runs on modest hardware
  design/                         design records and independent reviews
  archive/                        reference material not part of the catalog
.github/                          CI workflow, Dependabot, issue and PR templates
```

## Quality and safety

- CI runs `scripts/validate.sh`: JSON syntax, marketplace and plugin structure, skill/agent frontmatter, manifest-to-catalog consistency and shellcheck.
- Skills and plugins run with your agent's permissions. Several catalog entries carry Medium to Critical scanner ratings; those ratings are heuristic and the entries are unaudited, so read before trusting. See [SECURITY.md](SECURITY.md).
- Nothing in this repository stores credentials. Keys belong in environment variables or a password manager.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Changes are recorded in [CHANGELOG.md](CHANGELOG.md).

## Licence

Original content is MIT licensed ([LICENSE](LICENSE)). Third-party plugins and skills keep their own licences.
