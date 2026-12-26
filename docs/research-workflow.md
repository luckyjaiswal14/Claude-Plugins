# Reusable research workflow (Agent Reach)

Read-only research across public sources. Never post, comment, like, message, or log in on the user's behalf; never bypass authentication, paywalls or rate limits; respect each site's terms and robots rules.

## Before you start
1. `agent-reach doctor --text` to see which channels are ready. Only use ready ones.
2. If TLS errors appear on macOS, run commands with `SSL_CERT_FILE=/etc/ssl/cert.pem`.
3. State the research question, the decision it supports, and what would change the answer.

## Source map
| Need | Channel | Notes |
|---|---|---|
| Web pages, docs, pricing pages | `web` | Search and read; cite the URL |
| Code, repos, issues, releases | `github` | Uses the authenticated `gh` CLI; check stars, last push, licence, open issues |
| Talks, demos, tutorials | `youtube` | Subtitles when the video has them |
| Practitioner opinion | `reddit` (pending), `v2ex` | Treat as anecdote, not evidence |
| Anything needing a login | skip | Ask the user to log in, or leave it out and say so |

## Procedure
1. **Scope**: question, geography, time window, depth (quick / standard / deep).
2. **Collect**: 3 to 5 independent sources per claim; record URL and access date.
3. **Separate fact from inference**: quote or paraphrase sources; label your own conclusions as such.
4. **Cross-check** any number, price or date against a second source. If two sources disagree, report both.
5. **Gaps**: list what could not be verified and why (login-gated, blocked, outdated).
6. **Write up** using the template for the research type below. Save to `research/<yyyy-mm-dd>-<slug>.md`.

## Templates
- **Competitor research**: positioning, pricing (as listed, with date), features, reviews themes, what they do not do. No guesses about revenue.
- **Market research**: size claims with source and method, segments, trends, counter-evidence. Prefer primary or official sources.
- **Technology research**: what it is, maturity (releases, maintainers, licence), alternatives, failure modes, lock-in, a minimal test to run.
- **Business intelligence**: public facts only (filings, announcements, hiring pages, changelogs); flag anything stale.

## Output rules
Every claim has a source. Uncertain items say "unverified". Do not invent citations, quotes or figures.
