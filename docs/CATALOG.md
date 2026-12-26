# Catalog

Everything installed alongside this marketplace, grouped by purpose. All of it is third-party unless marked **own**. Nothing here is redistributed: entries are references to upstream sources.

Scanner column = rating from the `skills` installer's Snyk check at install time (heuristic, not an audit). Blank = no flag shown.

## Plugins (installed via `/plugin`)

| Plugin | Source | Purpose |
|---|---|---|
| `astryx-design` (**own**) | this repo | Astryx UI-library workflow skill |
| `astryx` | [meta/astryx](https://github.com/meta/astryx) | Official Astryx agent skill |
| `21st` | [21st-dev/claude-code-plugin](https://github.com/21st-dev/claude-code-plugin) | 21st.dev component search; MCP server needs sign-in |
| `document-skills` | [anthropics/skills](https://github.com/anthropics/skills) | pptx, docx, xlsx, pdf |
| `humanizer` | [blader/humanizer](https://github.com/blader/humanizer) | Remove AI tells from prose |
| `impeccable` | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Frontend design fluency |
| `ui-ux-pro-max` | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | UI/UX design intelligence |
| `frontend-slides` | [zarazhangrui/frontend-slides](https://github.com/zarazhangrui/frontend-slides) | HTML presentations |
| `superpowers` | [obra/superpowers](https://github.com/obra/superpowers) | Engineering workflow skills |
| `unslop` | [heydamir/unslop](https://github.com/heydamir/unslop) | De-slop AI-looking UI |

## Standalone skills (installed via `npx skills`)

### Design and frontend
| Skill | Source | Scanner |
|---|---|---|
| `hallmark` | Nutlope/hallmark | Medium |
| `hairline-create`, `hairline-adopt` | lucasmarkes/hairline | Medium |
| `shadcn` | shadcn-ui/ui | Medium |
| `web-artifacts-builder` | anthropics/skills | Critical |
| `brand-guidelines` | anthropics/skills | |
| `better-colors`, `better-typography` | jakubkrehel/skills | |
| `gsap-core`, `gsap-scrolltrigger`, `gsap-timeline`, `gsap-react` | greensock/gsap-skills | |
| `modern-web-guidance` | googlechrome/modern-web-guidance | Critical |
| `web-perf` | cloudflare/skills | Medium |
| `performance` | addyosmani/web-quality-skills | Medium |

### Testing
| Skill | Source | Scanner |
|---|---|---|
| `tdd` | mattpocock/skills | |
| `test-driven-development` | obra/superpowers | |
| `webapp-testing` | anthropics/skills | Medium |
| `playwright-cli` | microsoft/playwright-cli | High |
| `playwright-best-practices` | currents-dev/playwright-best-practices-skill | High |
| `vitest` | antfu/skills | |
| `e2e-testing-patterns`, `javascript-testing-patterns`, `python-testing-patterns` | wshobson/agents | |

### Marketing and SEO
| Skill | Source | Scanner |
|---|---|---|
| `copywriting`, `marketing-psychology` | coreyhaines31/marketingskills | |
| `content-strategy`, `seo-audit`, `ai-seo` | coreyhaines31/marketingskills | Medium |
| `programmatic-seo` | coreyhaines31/marketingskills | Critical |
| `seo` | addyosmani/web-quality-skills | Medium |
| `seo-geo` | resciencelab/opc-skills | Critical |

### AI engineering and MCP
| Skill | Source | Scanner |
|---|---|---|
| `agents-sdk` | cloudflare/skills | Medium |
| `mcp-builder` | anthropics/skills | High |

### Code quality, git and engineering process
| Skill | Source | Scanner |
|---|---|---|
| `improve-codebase-architecture` | mattpocock/skills | Critical |
| `code-review` | mattpocock/skills | Medium |
| `git-guardrails-claude-code` | mattpocock/skills | Medium |
| `git-commit` | github/awesome-copilot | Medium |
| `triage`, `to-spec`, `research` | mattpocock/skills | Critical, none, Medium |

### Databases
| Skill | Source | Scanner |
|---|---|---|
| `prisma-client-api` | prisma/skills | |
| `prisma-cli` | prisma/skills | High |

### Automation
| Skill | Source | Scanner |
|---|---|---|
| `browser-use` | browser-use/browser-use | Critical |

### Image, video and creative
| Skill | Source | Scanner |
|---|---|---|
| `algorithmic-art` | anthropics/skills | |
| `baoyu-compress-image` | JimLiu/baoyu-skills | |
| `hyperframes` (HTML to video) | heygen-com/hyperframes | Medium |

### Writing, research and social
| Skill | Source | Scanner |
|---|---|---|
| `internal-comms` | anthropics/skills | Medium |
| `copy-editing`, `customer-research`, `competitor-profiling`, `social` | coreyhaines31/marketingskills | Medium |
| `content-engine` | affaan-m/ecc | Medium |

### Game development
| Skill | Source | Scanner |
|---|---|---|
| `game-feel`, `game-ai`, `godot-gdscript` | gamedev-skills/awesome-gamedev-agent-skills | |
| `level-design` | gamedev-skills/awesome-gamedev-agent-skills | Medium |

### Mobile
| Skill | Source | Scanner |
|---|---|---|
| `swiftui-expert-skill` | AvdLee/SwiftUI-Agent-Skill | |
| `flutter-apply-architecture-best-practices` | flutter/agent-plugins | |

## Large local bundle

About 515 further skills from a third-party zip live only on the author's machine. Names are listed in [skills-bundle-manifest.md](skills-bundle-manifest.md). Licences are mixed and unreviewed, so the files are not published here.

## Considered and not installed

- **Already covered** by plugins or the local bundle: UI/UX (`frontend-design`, `design-taste-frontend`, `emil-design-eng`, `impeccable`, `ui-ux-pro-max`), Supabase Postgres, `agent-browser`, Stripe, Firecrawl, git worktree and branch skills (`superpowers`).
- **Need a paid account or API key**: Higgsfield (image/media), ElevenLabs (audio), Lark, Azure, Binance, MiniMax. Skipped so nothing sends data to a service you haven't chosen.
- **Removed after install**: `mastra` (Critical rating, and its description says it reports bugs to the vendor automatically); `prisma-database-setup` (deprecated alias of `prisma-orm-setup`).
- **Not found in the source repo**: `qa`, `edit-article`, `resolving-merge-conflicts`, `setup-pre-commit`, `hyperframes-core`.
