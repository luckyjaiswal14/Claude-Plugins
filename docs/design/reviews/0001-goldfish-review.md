# Goldfish review of docs/design/0001-ci-validation.md

Modes: Design Critic (REVIEW) against feature-spec-standard, plus Zoom-Out (REVIEW) against zoom-out-standard.
Repo facts checked read-only: `git ls-files`, `scripts/install-companions.sh`, `.claude-plugin/marketplace.json`, `docs/CATALOG.md`, `README.md`.

## (a) What the document proposes

Add two GitHub Actions workflows to a one-maintainer repo that publishes a Claude Code marketplace.

1. `validate.yml` runs on PRs and pushes to main and is meant to block. It runs `jq empty` on JSON files, `claude plugin validate .` with a pinned CLI, `shellcheck`, a relative-link check on markdown, and an existence check for local plugin `source` paths.
2. `upstream-names.yml` runs weekly and on manual dispatch and is non-blocking. It parses the `PLUGINS` and `SKILLS` bash arrays out of the installer, queries the GitHub contents API to confirm each named skill or plugin still exists upstream, and maintains a single "Upstream names drifted" issue.

It adds no secrets and no paid services. The rollout is staged. Three questions (branch protection, issue creation, whether PR workflows are wanted at all) are left for the human.

## (b) Missing requirements

- **No Alternatives Considered section.** The Alternatives Rule fails this document on its face. D1 to D5 reject sub-options (one workflow with `continue-on-error`, cloning repos), but the whole approach is never compared with anything:
  - a local `scripts/check.sh` or a git pre-commit hook;
  - running `install-companions.sh --dry-run`;
  - using the `skills` CLI's own listing and resolution for the existence check (flag availability unverified here, but it should be checked);
  - doing nothing for G2 and handling failures inside the installer.
- **No remediation path.** The weekly job reports drift, and nothing says who fixes it, how fast, or how the fix reaches the installer and the catalog together.
- **No success metrics.** There are no false-positive budget, runtime budget or detection-latency target. Section 8 uses "no false positives" with no definition.
- **Pinned CLI version is unspecified.** D4 and 5.1 step 3 say "pinned to a version recorded in the workflow file", but the document gives no version, no install mechanism ("the documented installer" is ambiguous: npm vs install script) and no bump procedure beyond "manual".
- **Permissions and trigger details are missing.** Nothing specifies a `permissions:` block, `concurrency`, timeouts or `pull_request` vs `pull_request_target` (the latter is dangerous; the former is correct for fork PRs and should be stated).
- **No definition of "exists".** There is no matching rule for skill identity (see edge cases).
- **No test plan for the workflows themselves.** D3 promises a "test fixture that fails if the format changes", but no workflow step or file runs it, and 5.1 has no test step.

## (c) Edge cases

- **Skill identity.** Check 5.2.2 looks for a directory named `<skill>` containing `SKILL.md`. The `skills` installer resolves names via the SKILL.md frontmatter `name` and various layouts (nested folders, plugin bundles). Directory name and frontmatter name can differ, so you get false "missing" reports. The recursive-search mitigation only covers path nesting, not name mismatch.
- **Git tree truncation.** The recursive tree API truncates large repos (`truncated: true`). Large entries such as `wshobson/agents` and `anthropics/skills` risk silent false "missing" results. The doc does not mention checking the flag.
- **Renamed or transferred repos.** The API returns redirects or 301s. A moved repo would be reported as missing or silently followed.
- **Plugin check 5.2.3 conflates two namespaces.** It says to confirm "the marketplace file exists in the upstream repo and declares that plugin". Installer entries use `plugin@marketplace-name`, and the marketplace name (e.g. `superpowers-dev`, `anthropic-agent-skills`) is not the repo name. The check must read `.claude-plugin/marketplace.json` `name` and compare, and the doc does not say so.
- **Self-reference.** The first PLUGINS entry is this repo's own marketplace (`luckyjaiswal14/Claude-Plugins astryx-design@luckyjaiswal-plugins`). On a pre-merge PR the upstream main does not yet contain the PR's changes, and the weekly job tests the repo against itself.
- **Marketplace entries not covered.** `marketplace.json` contains `hallmark` (Nutlope/hallmark) and `unslop` (heydamir/unslop) as GitHub sources. `claude plugin validate .` does not check that those remote repos still exist, and neither check 5.1.6 (local sources only) nor the weekly job (installer arrays only) covers them. Breaking these breaks `marketplace add` for everyone, which is the document's top-listed failure mode.
- **Scheduled workflows in public repos** are auto-disabled after 60 days without repo activity, and they only run from the default branch. For a one-maintainer repo with sporadic commits, the drift detector may quietly die.
- **Duplicate and shared source entries.** The same source repo appears on several lines, for example `anthropics/skills`, `cloudflare/skills`, `coreyhaines31/marketingskills` and `mattpocock/skills`, and `obra/superpowers` is in both PLUGINS and SKILLS. Without a dedupe, the "cache repo trees" claim has to handle this explicitly.
- **Parsing bash arrays.** Entries are space-delimited with variable arity. The parser will break on a comment inside the array, quoting changes, or an entry spanning lines. The installer has comments immediately before each array.
- **Auto-close** of the issue when the list is empty can reopen and close the same issue weekly, and it deletes history. The doc does not say how a manual close by the maintainer is handled.

## (d) Architectural weaknesses

- **G1 contradicts Q3.** G1 says "Block merges" and 5.1 says "blocking". Q3 admits one maintainer pushes directly to `main`. A `push` trigger runs after the fact and blocks nothing, and Q1 defers branch protection. As written, G1 is not achievable by this design, and the doc does not acknowledge it.
- **D2 contradicts the issue feature.** D2 says the token is "read-only". Creating and closing issues in 5.2.4 requires `issues: write`. The permission model is unstated and internally inconsistent.
- **Risks table vs 5.1.3.** The supply-chain row says "Use only `actions/checkout`... Everything else is shell". But step 3 installs the Claude Code CLI from the network, which is a larger third-party trust surface than any action, and it is not tracked as a risk. G4's "no new runtime dependencies" is also strained: this adds Node or the CLI binary plus shellcheck to CI.
- **Misplaced remediation.** The root cause of "a stale name makes `install-companions.sh` fail midway" is that the installer is fail-fast with `set -euo pipefail`. The installer loops have no per-entry error handling. The cheaper structural fix is to make the installer continue on per-entry failure and print a summary. This is not considered, and CI detection only reports the symptom a week later.
- **Reimplementing the resolver.** Section 5.2 reimplements skill discovery against the contents API, duplicating logic the `skills` CLI already has, and does so approximately (see edge cases). Reusing the installer's own resolution, or at minimum evaluating it, would remove the identity-mismatch class of false positives.
- **Section 9 is wrong.** It says nothing changes outside `.github/`. D3 requires a test fixture, the upstream job needs a parser script, and the pinned CLI version needs a home. These are new files outside `.github/`, and the repo has no `scripts/` test convention.
- **Catalog gap.** G2 says "a name in the installer or catalog" but 5.2.1 parses only the installer. `docs/CATALOG.md` is never read, so drift between catalog and installer is uncaught. The doc also says the installer is the "single source of truth", but the catalog is hand-maintained and has its own list.

## (e) Assumptions challenged

- **"~60 third-party skills and plugins"**: roughly correct (about 8 third-party plugins plus about 55 skill names across about 30 SKILLS lines). It is imprecise, and since the doc depends on "~30 repos" for rate-limit math it should be computed from the file.
- **"12 tracked files. No `.github/`, no tests, no `CLAUDE.md`, no `package.json`":** verified correct (`git ls-files` returns 12). `claude --version` is 2.1.258 and `shellcheck` is not installed, both as stated. Note that the design doc itself is untracked.
- **"Built-in token gives 1,000 requests/hour per repository":** the figure is plausible for `GITHUB_TOKEN`, but it is stated without a source. Verify against GitHub docs before relying on it. The real risk is not the rate limit but tree truncation and secondary rate limits.
- **"`claude plugin validate .` ... caught only because validation was run by hand":** unverifiable from the repo and presented as an observed failure. The same applies to the five "nonexistent" skills (`qa`, `edit-article`, `resolving-merge-conflicts`, `setup-pre-commit`, `hyperframes-core`), which were curation-time errors on a directory site, not drift. They are evidence of curator error, not upstream renames, so they overstate the need for a recurring job.
- **"Upstream repos rename or remove skills" as a recurring risk:** asserted without frequency data. For a one-maintainer personal repo, a manual `--dry-run` or a monthly manual check may be adequate. The doc never shows drift has occurred post-publication.
- **5.1.2 `jq empty` on "every `*.json`":** the repo has only two JSON files, and `claude plugin validate` already parses both, so this step is redundant (assuming validate works in CI, which the doc itself lists as unverified).
- **5.1.5 link check:** the repo has about 3 relative links total (`scripts/install-companions.sh`, `docs/CATALOG.md`, `skills-bundle-manifest.md`, `LICENSE`). A bespoke link checker is disproportionate. `claude plugin validate` is also assumed to be runnable unauthenticated in CI, and that is only a risk-table fallback, not a verified fact.

## (f) Findings

### Blockers

1. **Blocker. No alternatives analysis (Section 5.3 "Decisions", whole document).** The Alternatives Rule requires evaluating other viable designs, and the document only rejects sub-choices. Missing: local script or pre-commit hook, reuse of installer `--dry-run`/the `skills` CLI for resolution, fixing installer resilience instead. Recommend adding an Alternatives section with technical trade-offs.
2. **Blocker. G1 is not achievable as designed (Section 2 "G1. Block merges..." vs Section 7 "Q3 ... a single maintainer pushes directly to `main`" and Q1).** Without PRs or required checks nothing is blocked. Resolve Q1 and Q3 before the goal is stated, or restate G1 as "detect on push".
3. **Blocker. The central dependency is unverified (Section 6, first row "`claude plugin validate` needs authentication or network in CI").** Step 5.1.3 is the core of G1 and the design admits it may not work in CI. Verify before approval, and put the fallback (jq assertions) in the design, since it determines the whole shape of validate.yml.

### Major

4. **Major. Permission contradiction (D2 "built-in token, read-only" vs 5.2.4 "create or update a single issue").** Issues need `issues: write`. Specify the `permissions:` block per job, least privilege.
5. **Major. G2 coverage gap (Section 2 G2 "installer or catalog"; 5.2.1 parses only the installer).** The catalog is unchecked, and the two remote `marketplace.json` sources (`hallmark`, `unslop`) are unchecked by either workflow.
6. **Major. Skill-existence rule is likely wrong (5.2.2 "a directory named `<skill>` containing `SKILL.md`"; Section 6 nested-path row).** The installer matches on the skill's declared name, not necessarily directory. The recursion mitigation does not address name mismatch or API tree truncation. Define the match against frontmatter `name`, handle `truncated`, or reuse the `skills` CLI resolver.
7. **Major. Plugin check conflates repo and marketplace names (5.2.3 "declares that plugin").** Installer entries are `plugin@marketplace-name`. Specify the comparison against upstream `marketplace.json` `name` and its plugin list.
8. **Major. Root cause not addressed (Section 1 bullet 2, "A stale name makes `install-companions.sh` fail midway").** The installer is `set -euo pipefail` with no per-entry error handling. A resilient installer with a failure summary is smaller and fixes the user-facing symptom immediately. CI detection is a secondary measure.
9. **Major. YAGNI in validate.yml (5.1.2 and 5.1.5).** `jq empty` duplicates `claude plugin validate` for the only two JSON files, and the link checker covers about 3 relative links. Cut both, or justify with an observed failure. The simplest viable G1 is steps 3, 4 and 6 only.
10. **Major. Unspecified pinned version and install method (D4; 5.1.3 "documented installer").** A pin you cannot name is not a mitigation. Name the install mechanism and version, and add the CLI download to the supply-chain risk row, which currently claims only `actions/checkout` is third-party.
11. **Major. Section 9 is false ("Nothing here changes anything outside the repository's `.github/` directory").** D3's fixture, the parser, and the version pin need files elsewhere. State the full file list (and note `CLAUDE.md`/`CHANGELOG.md` if touched).
12. **Major. Weekly schedule fragility (5.2 "weekly schedule").** Public-repo schedules are disabled after 60 days of inactivity and run only from the default branch. For a sporadically-touched repo this will silently stop. Either accept it explicitly or document the re-enable procedure. Justify the need for a recurring job at all, since the evidence offered (Section 1) is curation errors, not post-publication drift.

### Nits

13. **Nit.** "~30 repos" and "~60 names" should be computed from the file. Several repos repeat (anthropics/skills 3x, cloudflare/skills 2x, obra/superpowers in both arrays).
14. **Nit.** The auto-close behaviour (5.2.4) does not say what happens when the maintainer closes the issue manually.
15. **Nit.** Section 8 "no false positives" is not measurable. Define a threshold (e.g. two consecutive clean runs against a known-good fixture).
16. **Nit.** The self-reference in the first `PLUGINS` entry (this repo's own marketplace) should be excluded from the upstream check or explained.
17. **Nit.** The header "Status: DRAFT" and Section 7 questions are fine, but Q2 (issues or not) should be decided before the issue logic in 5.2.4 is specified, since it may be deleted entirely.
18. **Nit.** The document lacks a success measure for G3 and G4, and says nothing about `shellcheck` being absent locally, so contributors cannot reproduce CI failures.

## Zoom-out verdict

The simplest design that serves the stated root problem is: (1) one blocking job with `claude plugin validate .` and `shellcheck` (and the local-source check only if validate does not cover it), and (2) an installer that tolerates per-entry failure and a manual or monthly dry-run resolution check, reusing the installer's own resolver. The weekly issue-managing workflow, the link checker, the jq pass and the installer parser are speculative relative to the evidence given, and they need justification or deferral.
