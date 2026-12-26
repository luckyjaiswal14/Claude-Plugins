# Claude-Plugins

A personal [Claude Code](https://claude.com/claude-code) plugin marketplace for UI design and frontend workflows, plus a documented, reproducible setup of the third-party skills I use alongside it.

## Install

```
/plugin marketplace add luckyjaiswal14/Claude-Plugins
/plugin install astryx-design@luckyjaiswal-plugins
```

Plugins in this marketplace:

| Plugin | Origin | Description |
|---|---|---|
| `astryx-design` | own | Workflow skill for building UIs with Meta's Astryx component library |
| `hallmark` | [Nutlope/hallmark](https://github.com/Nutlope/hallmark), MIT | Design skill for pages that look designed, not generated. Referenced from upstream |
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop), CC BY 4.0 | Turns AI-looking UI into a designed interface. Referenced from upstream |

Third-party entries are references to the upstream repositories, not copies.

## Reproduce the full setup

[`scripts/install-companions.sh`](scripts/install-companions.sh) installs every plugin and skill in the [catalog](docs/CATALOG.md) (design, frontend, testing, AI engineering, databases, automation, games, writing, research, mobile, git and marketing/SEO) at user scope.

```bash
scripts/install-companions.sh --dry-run   # print what would run
scripts/install-companions.sh
```

Requires the `claude` CLI and Node.js. Start a new Claude Code session afterwards.

## Repository layout

```
.claude-plugin/marketplace.json   marketplace definition
plugins/astryx-design/            the one plugin authored here
docs/CATALOG.md                   every installed plugin and skill, by purpose
docs/web-design-workflow.md       design workflow notes
docs/skills-bundle-manifest.md    names of a large local skill bundle (not redistributed)
CHANGELOG.md                      version history
scripts/install-companions.sh     reproducible installer
```

## Choosing what to install

Every installed skill adds its description to each session's context. Install the categories you actually use rather than everything; the catalog lists each skill's source and scanner rating so you can pick. Skills that need a paid account or API key are deliberately left out.

## Security

Skills and plugins run with your agent's permissions. The catalog records the installer's Snyk rating for each skill; several are rated Medium to Critical. Those ratings are heuristic and I have not audited the flagged skills line by line, so read a skill before enabling it, especially ones that run scripts or drive a browser.

## Licence

Original content in this repository is MIT licensed ([LICENSE](LICENSE)). Third-party plugins and skills keep their own licences.
