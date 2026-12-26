# Catalog

Everything `catalog/manifest.txt` installs, grouped by purpose. All of it is third-party unless marked **own**. Nothing here is redistributed: entries point at upstream sources.

**Scanner** is the rating the `skills` installer showed from Snyk at install time (heuristic, not an audit; a blank means no flag was shown, "not recorded" means I did not capture it). Plugins installed through marketplaces are not scanned by that tool. Read a skill before relying on it, especially one that runs scripts or drives a browser.

`scripts/validate.sh` fails CI if a manifest entry is missing from this file.

## Plugins

Installed with `/plugin marketplace add <source>` and `/plugin install <plugin>@<marketplace>`.

### Engineering

| Plugin | Marketplace source | Purpose |
|---|---|---|
| `specialist-agents` (**own**) | `luckyjaiswal14/Claude-Plugins` | Six lean subagents with safety rules (this repository) |
| `superpowers` | `obra/superpowers` | Engineering workflow skills (planning, TDD, review, debugging) |
| `claude-code-setup` | `anthropics/claude-plugins-official` | Read-only recommender for hooks, agents, skills and MCP servers |
| `egm` | `google/elephant-goldfish-model` | Elephant-Goldfish design workflow with independent review |

### Design and frontend

| Plugin | Marketplace source | Purpose |
|---|---|---|
| `astryx-design` (**own**) | `luckyjaiswal14/Claude-Plugins` | Astryx component-library workflow skill (this repository) |
| `astryx` | `meta/astryx` | Official Astryx agent skill from Meta |
| `21st` | `21st-dev/claude-code-plugin` | 21st.dev component search; MCP server needs sign-in |
| `impeccable` | `pbakaus/impeccable` | Frontend design fluency with review hooks |
| `ui-ux-pro-max` | `nextlevelbuilder/ui-ux-pro-max-skill` | UI/UX design intelligence and searchable style data |
| `frontend-slides` | `zarazhangrui/frontend-slides` | HTML presentation generator |
| `unslop` | `heydamir/unslop` | Turns AI-looking UI into a designed interface |

### Business, marketing and SEO

| Plugin | Marketplace source | Purpose |
|---|---|---|
| `claude-seo` | `AgriciDaniel/claude-seo` | SEO audits, schema, content and AI-search readiness |
| `founder-skill` | `jakeschincariol/founder-skill` | Business idea validation pack Upstream project identity not independently confirmed. |
| `replica-skill` | `jakeschincariol/replica-skill` | App-clone research, planning and build pack Upstream project identity not independently confirmed. |

### Productivity and writing

| Plugin | Marketplace source | Purpose |
|---|---|---|
| `document-skills` | `anthropics/skills` | docx, pdf, pptx and xlsx skills plus Anthropic examples |
| `humanizer` | `blader/humanizer` | Removes AI tells from prose |

## Standalone skills

Installed with `npx skills add <source> --skill <name> -g --agent claude-code`.

### Engineering

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `mcp-builder` | `anthropics/skills` | Build MCP servers | High |
| `agents-sdk` | `cloudflare/skills` | Cloudflare Agents SDK | Medium |
| `to-spec` | `mattpocock/skills` | Turn a conversation into a spec |  |
| `triage` | `mattpocock/skills` | Issue triage | Critical |
| `improve-codebase-architecture` | `mattpocock/skills` | Find architecture improvements | Critical |
| `code-review` | `mattpocock/skills` | Review changes against standards and spec | Medium |
| `research` | `mattpocock/skills` | Source-based research written to Markdown | Medium |
| `git-guardrails-claude-code` | `mattpocock/skills` | Guide for blocking destructive git commands with hooks (does not install them by itself) | Medium |
| `git-commit` | `github/awesome-copilot` | Conventional commits | Medium |
| `prisma-client-api` | `prisma/skills` | Prisma Client queries |  |
| `prisma-cli` | `prisma/skills` | Prisma 7 CLI | High |
| `browser-use` | `browser-use/browser-use` | Browser control via CDP | Critical |
| `swiftui-expert-skill` | `AvdLee/SwiftUI-Agent-Skill` | SwiftUI |  |
| `flutter-apply-architecture-best-practices` | `flutter/agent-plugins` | Flutter layered architecture |  |
| `game-feel` | `gamedev-skills/awesome-gamedev-agent-skills` | Game juice and feedback |  |
| `level-design` | `gamedev-skills/awesome-gamedev-agent-skills` | Level design | Medium |
| `game-ai` | `gamedev-skills/awesome-gamedev-agent-skills` | Enemy/NPC AI |  |
| `godot-gdscript` | `gamedev-skills/awesome-gamedev-agent-skills` | GDScript 2.0 for Godot 4 |  |
| `graphify` | `Graphify-Labs/graphify` | Codebase knowledge graph | Critical |
| `understand` | `Lum1104/Understand-Anything` | Interactive codebase knowledge graph | Critical |
| `cli-hub-meta-skill` | `HKUDS/CLI-Anything` | Discover CLI-Anything CLIs | Critical |

### Design and frontend

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `hallmark` | `Nutlope/hallmark` | Design skill for new pages that look designed | Medium |
| `hairline-create` | `lucasmarkes/hairline` | Create isometric line figures that answer the pointer | Medium |
| `hairline-adopt` | `lucasmarkes/hairline` | Convert an SVG into a Hairline figure | Medium |
| `shadcn` | `shadcn-ui/ui` | shadcn/ui components and projects | Medium |
| `better-colors` | `jakubkrehel/skills` | Palettes, semantic tokens, contrast checks |  |
| `better-typography` | `jakubkrehel/skills` | Type scale, spacing and text rendering |  |
| `gsap-core` | `greensock/gsap-skills` | GSAP core API |  |
| `gsap-scrolltrigger` | `greensock/gsap-skills` | GSAP scroll-linked animation |  |
| `gsap-timeline` | `greensock/gsap-skills` | GSAP timelines |  |
| `gsap-react` | `greensock/gsap-skills` | GSAP with React (useGSAP) |  |
| `modern-web-guidance` | `googlechrome/modern-web-guidance` | Current web-platform best practices | Critical |
| `brand-guidelines` | `anthropics/skills` | Apply a brand's colours and typography |  |
| `web-artifacts-builder` | `anthropics/skills` | Multi-component HTML artifacts (React, Tailwind, shadcn) | Critical |
| `algorithmic-art` | `anthropics/skills` | Generative art with p5.js |  |
| `web-perf` | `cloudflare/skills` | Core Web Vitals and loading performance | Medium |
| `performance` | `addyosmani/web-quality-skills` | Web performance optimisation | Medium |

### Testing

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `webapp-testing` | `anthropics/skills` | Test local web apps with Playwright | Medium |
| `tdd` | `mattpocock/skills` | Test-first development |  |
| `test-driven-development` | `obra/superpowers` | TDD workflow |  |
| `playwright-cli` | `microsoft/playwright-cli` | Browser automation and Playwright tests | High |
| `playwright-best-practices` | `currents-dev/playwright-best-practices-skill` | Playwright patterns, flakiness, CI | High |
| `vitest` | `antfu/skills` | Vitest unit testing |  |
| `e2e-testing-patterns` | `wshobson/agents` | Playwright/Cypress end-to-end patterns |  |
| `javascript-testing-patterns` | `wshobson/agents` | Jest/Vitest/Testing Library |  |
| `python-testing-patterns` | `wshobson/agents` | pytest patterns |  |

### Security

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `strix` | `usestrix/strix` | Nine skills for AI penetration testing with Strix; scanning needs Docker and an LLM key | High (several of the 9 skills) |
| `security-audit` | `cloudflare/security-audit-skill` | Cloudflare's security review skill | High |

### Research

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `Agent-Reach` | `Panniantong/Agent-Reach@agent-reach` |  |  |

### Business, marketing and SEO

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `copywriting` | `coreyhaines31/marketingskills` | Page copy |  |
| `content-strategy` | `coreyhaines31/marketingskills` | Content planning | Medium |
| `marketing-psychology` | `coreyhaines31/marketingskills` | Behavioural principles in marketing |  |
| `seo-audit` | `coreyhaines31/marketingskills` | Technical and on-page SEO audit | Medium |
| `ai-seo` | `coreyhaines31/marketingskills` | AI-answer visibility | Medium |
| `programmatic-seo` | `coreyhaines31/marketingskills` | SEO pages at scale | Critical |
| `copy-editing` | `coreyhaines31/marketingskills` | Tighten existing copy | Medium |
| `customer-research` | `coreyhaines31/marketingskills` | Synthesise customer research | Medium |
| `competitor-profiling` | `coreyhaines31/marketingskills` | Dated competitor profiles | Medium |
| `social` | `coreyhaines31/marketingskills` | Organic social content | Medium |
| `seo` | `addyosmani/web-quality-skills` | General SEO optimisation | Medium |
| `seo-geo` | `resciencelab/opc-skills` | SEO and generative-engine optimisation | Critical |
| `content-engine` | `affaan-m/ecc` | Multi-platform content systems | Medium |
| `internal-comms` | `anthropics/skills` | Internal communications formats | Medium |

### Productivity and writing

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `prompt-master` | `nidhinjs/prompt-master` | Write and adapt prompts for AI tools | High |
| `i-have-adhd` | `ayghri/i-have-adhd` | ADHD-friendly output style | Medium |
| `obsidian-markdown` | `obsidianmd/obsidian-skills` | Obsidian-flavoured Markdown |  |
| `planning-with-files` | `othmanadi/planning-with-files` | Persistent file-based planning (declares hooks) | Medium |

### Video and creative

| Skill | Source | Purpose | Scanner |
|---|---|---|---|
| `hyperframes` | `heygen-com/hyperframes` | HTML-to-video rendering | Medium |
| `ffmpeg-skill` | `kajisho5/ffmpeg-skill` | Video and audio editing with ffmpeg | Medium |
| `baoyu-compress-image` | `JimLiu/baoyu-skills` | Compress images to WebP/PNG |  |

## Command-line tools

Installed in isolated environments with `uv tool install` (opt-in: `--with-tools`).

| Tool | Source | Purpose |
|---|---|---|
| `strix` | `strix-agent` | Nine skills for AI penetration testing with Strix; scanning needs Docker and an LLM key |
| `agent-reach` | `https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip` | Read-only research of web, GitHub, YouTube, V2EX |
| `cli-hub` | `cli-anything-hub` | CLI-Anything registry client |
| `auto-editor` | `auto-editor` | Silence- and motion-based cutting |
| `scenedetect` | `scenedetect[opencv-headless]` | Scene boundary detection |
| `yt-dlp` | `yt-dlp` | Media/subtitle download |

## MCP servers

Registered at user scope (opt-in: `--with-mcp`).

| Server | Command | Purpose |
|---|---|---|
| `playwright` | `stdio npx -y @playwright/mcp@latest` | Browser automation MCP |
| `supabase` | `http https://mcp.supabase.com/mcp?read_only=true` | Supabase MCP, read-only URL; needs your sign-in |
| `freellmapi` | `stdio npx -y freellmapi mcp` | Setup helper for a local free-tier model gateway; router needs Docker or the desktop app |

## Considered and not included

- **Account, key or paid-service dependencies:** Higgsfield, ElevenLabs, Lark, Azure and Binance skills. Skipped so nothing sends data to a service you have not chosen.
- **Heavy or desktop-bound:** Docker, Blender, GIMP, LibreOffice, ComfyUI and local image, video, voice and music models. See [docs/video-production.md](video-production.md) for what runs on modest hardware.
- **Overlap with plugins above:** user-level copies of `document-skills`, `claude-seo` and `superpowers` skills.
- **Removed after trial:** `mastra` (its description says it reports bugs to the vendor automatically) and `prisma-database-setup` (a deprecated alias).
- **Deferred pending a decision:** Everything Claude Code (hooks plus hundreds of overlapping skills), Claude-Mem (records sessions and runs a background service) and reverse-engineering tools such as Craft Anything and REA (use only on software you own or are authorised to study).

## Archive

[`docs/archive/skills-bundle-manifest.md`](archive/skills-bundle-manifest.md) lists the names in a larger third-party skill bundle used locally. Its licences are mixed and unreviewed, so it is not part of the catalog and no files are published.
