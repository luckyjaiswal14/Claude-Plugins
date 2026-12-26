#!/usr/bin/env bash
# Repository checks, run locally and in CI. Needs: bash, git, jq. Optional: shellcheck.
# Usage: scripts/validate.sh
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT" || exit 1
ERR=0

# t <description> <command...>: run the command quietly and report ok/FAIL.
t() {
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "ok:   $desc"; else echo "FAIL: $desc"; ERR=$((ERR + 1)); fi
}
fail() { echo "FAIL: $*"; ERR=$((ERR + 1)); }

command -v jq >/dev/null || { echo "jq is required"; exit 2; }

# 1. JSON syntax
while IFS= read -r f; do t "valid JSON: $f" jq empty "$f"; done < <(git ls-files '*.json')

# 2. Marketplace: required fields, unique plugin names, local sources exist
M=.claude-plugin/marketplace.json
t "marketplace has name, owner and plugins" jq -e '.name and .owner.name and (.plugins | length > 0)' "$M"
dups=$(jq -r '.plugins[].name' "$M" | sort | uniq -d)
if [[ -n "$dups" ]]; then fail "duplicate plugin names: $dups"; else echo "ok:   plugin names unique"; fi
while IFS= read -r src; do
  t "local plugin has plugin.json: $src" test -f "$src/.claude-plugin/plugin.json"
done < <(jq -r '.plugins[] | select(.source | type == "string") | .source' "$M")

# 3. Skill and agent files need frontmatter with name and description
check_frontmatter() {
  local f="$1" kind="$2" first block
  first=$(head -n 1 "$f")
  if [[ "$first" != "---" ]]; then fail "$kind has no frontmatter: $f"; return; fi
  block=$(awk 'NR==1{next} /^---$/{exit} {print}' "$f")
  if grep -q '^name:' <<<"$block" && grep -q '^description:' <<<"$block"; then
    echo "ok:   $kind frontmatter: $f"
  else
    fail "$kind missing name or description: $f"
  fi
}
while IFS= read -r f; do check_frontmatter "$f" skill; done < <(git ls-files 'plugins/*/skills/*/SKILL.md')
while IFS= read -r f; do check_frontmatter "$f" agent; done < <(git ls-files 'plugins/*/agents/*.md')

# 4. Every manifest entry appears in the catalog
while IFS='|' read -r kind _group source items; do
  [[ -z "${kind// }" || "${kind:0:1}" == "#" ]] && continue
  names=()
  case "$kind" in
    plugin) names=("${items%@*}") ;;
    skill)  if [[ "$items" == "-" ]]; then names=("${source##*/}"); names[0]="${names[0]%@*}"; else read -ra names <<<"$items"; fi ;;
    uvtool) names=("$items") ;;
    mcp)    names=("$source") ;;
    *) fail "unknown manifest kind: $kind"; continue ;;
  esac
  for n in "${names[@]}"; do t "catalog mentions \`$n\`" grep -qF "\`$n\`" docs/CATALOG.md; done
done < catalog/manifest.txt

# 5. Shell scripts
t "install script syntax" bash -n scripts/install-companions.sh
if command -v shellcheck >/dev/null; then
  t "shellcheck" shellcheck scripts/*.sh
else
  echo "skip: shellcheck not installed"
fi

echo
if [[ $ERR -eq 0 ]]; then echo "All checks passed."; else echo "$ERR check(s) failed."; exit 1; fi
