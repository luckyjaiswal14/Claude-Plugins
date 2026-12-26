#!/usr/bin/env bash
# Installs the third-party plugins and skills listed in docs/CATALOG.md into your
# user-level Claude Code config. Third-party code: review before you run it.
# Usage: scripts/install-companions.sh [--dry-run]
set -euo pipefail

DRY=0; [[ "${1:-}" == "--dry-run" ]] && DRY=1
run() { echo "+ $*"; [[ $DRY -eq 1 ]] || "$@"; }

command -v claude >/dev/null || { echo "claude CLI not found"; exit 1; }
command -v npx   >/dev/null || { echo "npx not found (install Node.js)"; exit 1; }

# --- Plugins: "<marketplace repo> <plugin@marketplace>" ---
PLUGINS=(
  "luckyjaiswal14/Claude-Plugins astryx-design@luckyjaiswal-plugins"
  "meta/astryx astryx@astryx"
  "21st-dev/claude-code-plugin 21st@21st"
  "anthropics/skills document-skills@anthropic-agent-skills"
  "blader/humanizer humanizer@humanizer"
  "pbakaus/impeccable impeccable@impeccable"
  "nextlevelbuilder/ui-ux-pro-max-skill ui-ux-pro-max@ui-ux-pro-max-skill"
  "zarazhangrui/frontend-slides frontend-slides@frontend-slides"
  "obra/superpowers superpowers@superpowers-dev"
)
for entry in "${PLUGINS[@]}"; do
  read -r repo plugin <<<"$entry"
  run claude plugin marketplace add "$repo"
  run claude plugin install "$plugin"
done

# --- Standalone skills: "<source repo> <skill> [<skill> ...]" ---
SKILLS=(
  "Nutlope/hallmark hallmark"
  "lucasmarkes/hairline hairline-create hairline-adopt"
  "anthropics/skills brand-guidelines webapp-testing web-artifacts-builder"
  "coreyhaines31/marketingskills copywriting content-strategy marketing-psychology seo-audit ai-seo programmatic-seo"
  "jakubkrehel/skills better-colors better-typography"
  "addyosmani/web-quality-skills seo performance"
  "resciencelab/opc-skills seo-geo"
  "mattpocock/skills tdd"
  "obra/superpowers test-driven-development"
  "microsoft/playwright-cli playwright-cli"
  "shadcn-ui/ui shadcn"
  "greensock/gsap-skills gsap-core gsap-scrolltrigger gsap-timeline gsap-react"
  "googlechrome/modern-web-guidance modern-web-guidance"
  "cloudflare/skills web-perf"
  "currents-dev/playwright-best-practices-skill playwright-best-practices"
  "antfu/skills vitest"
  "wshobson/agents e2e-testing-patterns javascript-testing-patterns python-testing-patterns"
  "cloudflare/skills agents-sdk"
  "anthropics/skills algorithmic-art mcp-builder internal-comms"
  "JimLiu/baoyu-skills baoyu-compress-image"
  "heygen-com/hyperframes hyperframes"
  "prisma/skills prisma-client-api prisma-cli"
  "mattpocock/skills to-spec triage improve-codebase-architecture code-review research git-guardrails-claude-code"
  "browser-use/browser-use browser-use"
  "gamedev-skills/awesome-gamedev-agent-skills game-feel level-design game-ai godot-gdscript"
  "coreyhaines31/marketingskills copy-editing customer-research competitor-profiling social"
  "affaan-m/ecc content-engine"
  "AvdLee/SwiftUI-Agent-Skill swiftui-expert-skill"
  "flutter/agent-plugins flutter-apply-architecture-best-practices"
  "github/awesome-copilot git-commit"
)
for entry in "${SKILLS[@]}"; do
  read -r repo skills <<<"$entry"
  args=(); for s in $skills; do args+=(--skill "$s"); done
  run npx -y skills add "$repo" "${args[@]}" -g --agent claude-code -y
done

echo "Done. Start a new Claude Code session so everything loads."
