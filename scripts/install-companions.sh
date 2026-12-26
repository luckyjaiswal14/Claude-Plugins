#!/usr/bin/env bash
# Installs the plugins and skills listed in catalog/manifest.txt into your user-level
# Claude Code configuration.
#
# Third-party code runs with your agent's permissions. Read docs/CATALOG.md and use
# --dry-run first. Nothing is installed without an explicit run of this script.
#
# Usage: scripts/install-companions.sh [options]
#   --dry-run       print the commands without running them
#   --review        do not pass -y to `npx skills add`, so its scanner prompt is shown
#   --group NAME    only entries in one group (engineering, design, research, security,
#                   testing, video, business, productivity)
#   --only KIND     only "plugins" or "skills"
#   --with-tools    also install the uv command-line tools (strix, agent-reach, ...)
#   --with-mcp      also register the MCP servers (playwright, supabase, freellmapi)
#   -h, --help      show this help
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$ROOT/catalog/manifest.txt"

DRY=0; REVIEW=0; GROUP=""; ONLY=""; TOOLS=0; MCP=0
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY=1 ;;
    --review) REVIEW=1 ;;
    --group) GROUP="${2:-}"; shift ;;
    --only) ONLY="${2:-}"; shift ;;
    --with-tools) TOOLS=1 ;;
    --with-mcp) MCP=1 ;;
    -h|--help) sed -n '2,19p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

need() { command -v "$1" >/dev/null 2>&1 || { echo "missing required command: $1" >&2; exit 1; }; }
[[ $DRY -eq 1 ]] || need claude
need npx
[[ $TOOLS -eq 0 ]] || need uv
[[ -f "$MANIFEST" ]] || { echo "manifest not found: $MANIFEST" >&2; exit 1; }

FAILED=(); OK=0; SKIPPED=0
MARKETPLACES=" "

run() {
  echo "+ $*"
  [[ $DRY -eq 1 ]] && return 0
  "$@"
}

record() { # record <label> <command...>
  local label="$1"; shift
  if run "$@"; then OK=$((OK + 1)); else FAILED+=("$label"); fi
}

while IFS='|' read -r kind group source items; do
  [[ -z "${kind// }" || "${kind:0:1}" == "#" ]] && continue
  [[ -n "$GROUP" && "$group" != "$GROUP" ]] && { SKIPPED=$((SKIPPED + 1)); continue; }

  case "$kind" in
    plugin)
      [[ "$ONLY" == "skills" ]] && continue
      if [[ "$MARKETPLACES" != *" $source "* ]]; then
        record "marketplace $source" claude plugin marketplace add "$source"
        MARKETPLACES+="$source "
      fi
      record "plugin $items" claude plugin install "$items"
      ;;
    skill)
      [[ "$ONLY" == "plugins" ]] && continue
      cmd=(npx -y skills add "$source" -g --agent claude-code)
      [[ $REVIEW -eq 1 ]] || cmd+=(-y)
      if [[ "$items" != "-" ]]; then
        for s in $items; do cmd+=(--skill "$s"); done
      fi
      record "skills $source ${items}" "${cmd[@]}"
      ;;
    uvtool)
      [[ $TOOLS -eq 1 ]] || { SKIPPED=$((SKIPPED + 1)); continue; }
      record "tool $source" uv tool install "$source"
      ;;
    mcp)
      [[ $MCP -eq 1 ]] || { SKIPPED=$((SKIPPED + 1)); continue; }
      read -r transport rest <<<"$items"
      if [[ "$transport" == "http" ]]; then
        record "mcp $source" claude mcp add --scope user --transport http "$source" "$rest"
      else
        # shellcheck disable=SC2086  # intentional word splitting of the command line
        record "mcp $source" claude mcp add --scope user "$source" -- $rest
      fi
      ;;
    *) echo "unknown kind in manifest: $kind" >&2; FAILED+=("manifest line: $kind|$group|$source") ;;
  esac
done < "$MANIFEST"

echo
echo "Done: $OK succeeded, ${#FAILED[@]} failed, $SKIPPED skipped (options not selected)."
if [[ ${#FAILED[@]} -gt 0 ]]; then
  printf 'Failed:\n'; printf '  - %s\n' "${FAILED[@]}"
  echo "Upstream names change. Re-run after checking docs/CATALOG.md, or report the entry."
  exit 1
fi
[[ $DRY -eq 1 ]] || echo "Start a new Claude Code session so everything loads."
