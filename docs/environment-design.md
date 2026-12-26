# Environment design

How the tools in this repository fit together, and the rules that keep a large Claude Code setup maintainable. The goal is capability that stays reliable, not the highest plugin count.

## Six groups

| Group | Typical tools | Notes |
|---|---|---|
| Engineering | `superpowers`, `egm`, `claude-code-setup`, `graphify`, `understand`, `planning-with-files` | Plan, design, implement, review |
| Design and frontend | `hallmark`, `impeccable`, `ui-ux-pro-max`, `astryx`, `21st`, Playwright MCP | One component system and one visual direction per project |
| Research | `agent-reach`, `research-agent`, `claude-seo` | Read-only, cited, no logins |
| Security and testing | `strix`, `security-audit`, Playwright, Vitest/pytest skills | Authorised targets only |
| Video and creative | `hyperframes`, `ffmpeg-skill`, `auto-editor`, `scenedetect` | Check hardware and licences first |
| Career and productivity | `career-assistant`, `prompt-master`, `obsidian-markdown` | Drafts only |

## Principles

1. **Skills on demand.** Every user-level skill adds its description to every session. Keep large families (cloud vendors, business-role packs, career tooling) in project-level `.claude/skills/` or in a plugin you can toggle.
2. **MCP only where an integration is genuinely needed.** A CLI you already have (for example `gh`) usually beats another server.
3. **One of each.** One component system, one visual-direction skill, one office-document stack per project. Duplicates fight over triggers.
4. **Agents are few and narrow.** See [`specialist-agents`](../plugins/specialist-agents). Do not recreate roles that a plugin already provides.
5. **Hooks are expensive.** Hooks that run on every Read, Edit or Grep add latency and surprises. Enable hook-bearing plugins where they are needed.
6. **Secrets stay out.** Keys live in environment variables or a password manager, never in chat, repositories or `CLAUDE.md`.
7. **Reversible changes.** Back up `~/.claude.json` and `~/.claude/settings.json` before changing configuration; prefer isolated installs (`uv tool`, project folders).
8. **Verify before claiming.** An installed tool is "working" only after a test that exercises it. [CATALOG.md](CATALOG.md) lists scanner ratings, not guarantees.

## Hardware checks before heavy installs

Check free disk (`df -h /`) and RAM first. Local video, voice and image models need several gigabytes of downloads and, in practice, a discrete GPU; on a laptop with limited memory prefer hosted services you choose yourself. Docker-based tools (for example Strix and the FreeLLMAPI router) need Docker running.

## Keeping it healthy

- Re-run an inventory after large changes (plugins, skills, hooks, MCP servers, name collisions).
- Watch for skills that share a name (`setup`, `pdf`): which one a slash command selects is undefined.
- Remove what you do not use: `claude plugin disable <name>` is cheaper than carrying it.
