# specialist-agents

Six subagents with narrow tool access and explicit safety rules. They are deliberately short: they carry judgement and guardrails, while task knowledge comes from skills you already have.

| Agent | Use it for | Tools |
|---|---|---|
| `architect` | Design documents and trade-off analysis before implementation | Read, Grep, Glob, Bash, WebFetch |
| `frontend-designer` | UI, dashboards, responsive layout, accessibility | Read, Grep, Glob, Edit, Write, Bash |
| `security-auditor` | Defensive review of code and systems you own | Read, Grep, Glob, Bash |
| `research-agent` | Read-only public research with cited sources | Read, Write, Bash, WebFetch, WebSearch |
| `video-producer` | Scripts, storyboards, edits, captions | Read, Write, Edit, Bash, Glob |
| `career-assistant` | Resume, matching and interview prep; drafts only | Read, Write, Edit, Grep, Glob |

## Install

```
/plugin marketplace add luckyjaiswal14/Claude-Plugins
/plugin install specialist-agents@luckyjaiswal-plugins
```

Invoke an agent by asking Claude to use it, for example "use the security-auditor agent to review this repo".

## Design notes

- No senior-developer, backend, code-reviewer or SEO agents: superpowers, the `agency-*` skills and `claude-seo` already cover those roles, and duplicates add context cost without adding capability.
- `security-auditor` never tests systems you have not said you own. `career-assistant` and `research-agent` never post, send or log in.
