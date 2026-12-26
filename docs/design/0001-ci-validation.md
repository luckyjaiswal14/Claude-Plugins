# Design 0001: Continuous validation for the Claude-Plugins marketplace

Status: PARTIALLY IMPLEMENTED (reduced scope). The independent review ([reviews/0001-goldfish-review.md](reviews/0001-goldfish-review.md)) recommended keeping one blocking job and deferring the rest.

Implemented: `.github/workflows/validate.yml` runs `scripts/validate.sh` (JSON syntax, marketplace and plugin structure, skill/agent frontmatter, manifest-to-catalog consistency) and shellcheck; the installer now tolerates per-entry failures and reads `catalog/manifest.txt`.
Deferred: the weekly upstream-name drift workflow, issue automation, link checking, required status checks (Q1 to Q3 below remain open).
Author: Claude (Elephant phase), for Lucky Jaiswal.

## 1. Problem

_Sections 1 to 9 are the original design as reviewed, kept as a historical record. Counts and the "current state" describe the repository at that time._

This repository publishes a Claude Code marketplace (`.claude-plugin/marketplace.json`), one authored plugin (`plugins/astryx-design`), an installer (`scripts/install-companions.sh`) and a catalog of third-party skills (`docs/CATALOG.md`). Today nothing checks any of it automatically. Observed failure modes:

- A malformed `marketplace.json` or `plugin.json` breaks `/plugin marketplace add` for every user. It was caught only because validation was run by hand (`claude plugin validate .`).
- The installer and catalog name ~60 third-party skills and plugins by repository and skill name. Upstream repos rename or remove skills. This already happened during curation: `qa`, `edit-article`, `resolving-merge-conflicts`, `setup-pre-commit` and `hyperframes-core` were listed on a directory site but did not exist in their source repos. A stale name makes `install-companions.sh` fail midway.
- The installer runs third-party code with the user's permissions, and the catalog records scanner ratings by hand. Ratings drift.

## 2. Goals

G1. Block merges that break the marketplace manifest or the authored plugin.
G2. Detect when a name in the installer or catalog no longer exists upstream, without blocking unrelated pull requests.
G3. Keep the installer shell script free of common shell errors.
G4. Keep the cost near zero: no paid services, no secrets, no new runtime dependencies for contributors.

## 3. Non-goals

- Auditing the security of third-party skills. The catalog's scanner column stays a heuristic and is not enforced.
- Publishing, releasing or versioning automation.
- Testing skill behaviour.
- Supporting any host other than GitHub Actions.

## 4. Current state

12 tracked files. No `.github/`, no tests, no `CLAUDE.md`, no `package.json`. `claude plugin validate .` passes locally (Claude Code 2.1.258). `shellcheck` is not installed locally. One maintainer.

## 5. Proposed design

Two GitHub Actions workflows, each a single job on `ubuntu-latest`.

### 5.1 `validate.yml` (on pull request and on push to main; blocking)

1. Checkout.
2. `jq empty` on every `*.json` file (syntax).
3. `claude plugin validate .` (manifest and plugin schema). Installed with the documented installer of the Claude Code CLI, pinned to a version recorded in the workflow file.
4. `shellcheck scripts/*.sh`.
5. Check that every relative link in `README.md` and `docs/*.md` resolves to a file in the repo.
6. Check that every plugin directory referenced by a relative `source` in `marketplace.json` exists.

### 5.2 `upstream-names.yml` (weekly schedule and manual dispatch; non-blocking, opens or updates one issue)

1. Parse the `PLUGINS` and `SKILLS` arrays from `scripts/install-companions.sh`.
2. For each `<repo> <skill>`, query the GitHub contents API for the repo and look for a directory named `<skill>` containing `SKILL.md`, or a skill declared in a manifest. Report any that are missing.
3. For each plugin entry, confirm the marketplace file exists in the upstream repo and declares that plugin.
4. If any are missing, create or update a single issue titled "Upstream names drifted" with the list. Close it automatically when the list is empty.

### 5.3 Decisions

D1. **Two workflows, not one.** Upstream drift is outside the contributor's control and would block unrelated pull requests if it ran as a required check. Rejected: one workflow with `continue-on-error`, because it hides real failures.
D2. **Use the GitHub API with the workflow's built-in token, read-only.** No personal tokens, no secrets. Rejected: cloning every upstream repo, which is slow and rate-limit-heavy for ~30 repos.
D3. **Parse the installer rather than duplicate its lists.** The installer stays the single source of truth. Cost: the parser depends on the array format. Mitigated by a test fixture that fails if the format changes.
D4. **Pin the Claude Code CLI version.** A new CLI release can change validation rules and fail every pull request at once. Cost: a manual bump. Accepted.
D5. **Do not enforce scanner ratings.** They come from an interactive installer with no stable API and no documented semantics.

## 6. Risks and mitigations

| Risk | Mitigation |
|---|---|
| `claude plugin validate` needs authentication or network in CI | Verify in a throwaway branch before relying on it. Fallback: validate against the documented JSON structure with `jq` assertions. |
| GitHub API rate limits on the weekly job (~30 repos, a few calls each) | The built-in token gives 1,000 requests/hour per repository. Add a short sleep and cache repo trees within a run. |
| False "missing" reports when a skill lives in a nested path | Search the repo tree recursively for `<skill>/SKILL.md` before reporting. |
| Weekly issue becomes noise | One issue only, updated in place, auto-closed when clean. |
| Third-party workflow actions are a supply-chain risk | Use only `actions/checkout`, pinned to a commit SHA. Everything else is shell. |

## 7. Open questions (need a human decision)

Q1. Is a required status check on `main` wanted, or are workflows advisory? Branch protection changes repository settings and is deliberately not part of this design.
Q2. Should the weekly job open issues on this public repository, or only fail visibly in the Actions tab?
Q3. Does the maintainer want pull-request workflows at all, given a single maintainer pushes directly to `main`?

## 8. Rollout

1. Land `validate.yml` alone and watch it for one week.
2. Land `upstream-names.yml` in manual-dispatch mode only and read its output.
3. Enable the schedule only after the first two runs produce no false positives.

## 9. Approval

Nothing here changes anything outside the repository's `.github/` directory. Implementation requires explicit approval of Q1 to Q3 and of this document.
