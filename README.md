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
npx skills add lucasmarkes/hairline -g --agent claude-code   # hairline-create, hairline-adopt
```

Review any skill before installing: skills run with your agent's permissions.
