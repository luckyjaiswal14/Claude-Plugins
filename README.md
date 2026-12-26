# Claude-Plugins

Personal Claude Code plugin marketplace.

```
/plugin marketplace add luckyjaiswal14/Claude-Plugins
/plugin install astryx-design@luckyjaiswal-plugins
/plugin install hallmark@luckyjaiswal-plugins
/plugin install unslop@luckyjaiswal-plugins
```

| Plugin | What it does |
|---|---|
| `astryx-design` | Skill for building UIs with Meta's Astryx component library (template-first workflow, theme rules, CLI). Prerequisite in your app: `npm i @astryxdesign/core @astryxdesign/theme-neutral @stylexjs/stylex` and `npm i -D @astryxdesign/cli`. |
| `hallmark` | Third-party design skill by [Nutlope](https://github.com/Nutlope/hallmark) (MIT), pulled from upstream, not copied here. |

| `unslop` | Third-party UI de-slop skill by [heydamir](https://github.com/heydamir/unslop) (CC BY 4.0), pulled from upstream. |

## Other tools used alongside (installed from their own sources)

```
/plugin marketplace add meta/astryx                      # official Astryx plugin
/plugin marketplace add 21st-dev/claude-code-plugin      # 21st.dev (MCP server, needs sign-in via /mcp)
/plugin marketplace add anthropics/skills                # then: /plugin install document-skills@anthropic-agent-skills (pptx, docx, xlsx, pdf)
/plugin marketplace add blader/humanizer                 # /plugin install humanizer@humanizer
/plugin marketplace add pbakaus/impeccable               # /plugin install impeccable@impeccable
/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill   # /plugin install ui-ux-pro-max@ui-ux-pro-max-skill
/plugin marketplace add zarazhangrui/frontend-slides     # /plugin install frontend-slides@frontend-slides
npx skills add lucasmarkes/hairline -g --agent claude-code   # hairline-create, hairline-adopt
```

Review any skill before installing: skills run with your agent's permissions.

## Local skills bundle and web-design guide

- `SKILLS-BUNDLE.md` lists the names of ~515 extra skills installed locally from a third-party zip (not redistributed).
- Web-design workflow notes (from a personal PDF guide): UI UX Pro Max skill + 21st.dev components + Framer Motion (`npm i framer-motion`) + a structured prompt (audience, goal, style, requirements).

## From claudeskills.info (homepage top picks)

```
/plugin marketplace add obra/superpowers                 # /plugin install superpowers@superpowers-dev
npx skills add anthropics/skills --skill brand-guidelines --skill webapp-testing -g --agent claude-code
npx skills add coreyhaines31/marketingskills --skill copywriting --skill content-strategy --skill marketing-psychology --skill seo-audit --skill ai-seo --skill programmatic-seo -g --agent claude-code
npx skills add jakubkrehel/skills --skill better-colors -g --agent claude-code
npx skills add addyosmani/web-quality-skills --skill seo -g --agent claude-code
npx skills add resciencelab/opc-skills --skill seo-geo -g --agent claude-code
npx skills add mattpocock/skills --skill tdd -g --agent claude-code
npx skills add obra/superpowers --skill test-driven-development -g --agent claude-code
npx skills add microsoft/playwright-cli --skill playwright-cli -g --agent claude-code
```

Snyk rated `programmatic-seo` and `seo-geo` Critical and `playwright-cli` High in the installer's scan (heuristic, details unreviewed). Review before use.
