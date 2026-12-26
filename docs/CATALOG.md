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

## Large local bundle

About 515 further skills from a third-party zip live only on the author's machine. Names are listed in [skills-bundle-manifest.md](skills-bundle-manifest.md). Licences are mixed and unreviewed, so the files are not published here.

## Not installed

`qa` (mattpocock/skills): listed on claudeskills.info but not found in the source repo.
