#!/bin/bash
# setup.sh — Install Codex God Setup globally
# Makes all agents, skills, hooks, patterns, and routing available in every project.
#
# Usage: ./setup.sh
# Safe to run multiple times (idempotent).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CODEX_DIR="$HOME/.codex"
AGENTS_DIR="$HOME/.agents"

echo "=== Codex God Setup — Global Install ==="
echo ""

# ── 1. Agents ──────────────────────────────────────────────
echo "[1/7] Installing agents..."
mkdir -p "$CODEX_DIR/agents"
cp "$SCRIPT_DIR/agents/"*.md "$CODEX_DIR/agents/"
AGENT_COUNT=$(ls "$SCRIPT_DIR/agents/"*.md | wc -l | tr -d ' ')
echo "  ✓ $AGENT_COUNT agents → ~/.codex/agents/"

# ── 2. Skills ──────────────────────────────────────────────
echo "[2/7] Installing skills..."
mkdir -p "$AGENTS_DIR/skills"
cp -r "$SCRIPT_DIR/.agents/skills/"* "$AGENTS_DIR/skills/"
SKILL_COUNT=$(ls -d "$SCRIPT_DIR/.agents/skills/"*/ | wc -l | tr -d ' ')
echo "  ✓ $SKILL_COUNT skills → ~/.agents/skills/"

# ── 3. Patterns ───────────────────────────────────────────
echo "[3/7] Installing patterns..."
mkdir -p "$CODEX_DIR/patterns"
cp "$SCRIPT_DIR/patterns/"*.md "$CODEX_DIR/patterns/"
PATTERN_COUNT=$(ls "$SCRIPT_DIR/patterns/"*.md | wc -l | tr -d ' ')
echo "  ✓ $PATTERN_COUNT patterns → ~/.codex/patterns/"

# ── 4. Hooks ──────────────────────────────────────────────
echo "[4/7] Installing hooks..."
mkdir -p "$CODEX_DIR/hooks"
cp "$SCRIPT_DIR/.codex/hooks/"*.sh "$CODEX_DIR/hooks/"
chmod +x "$CODEX_DIR/hooks/"*.sh
HOOK_COUNT=$(ls "$SCRIPT_DIR/.codex/hooks/"*.sh | wc -l | tr -d ' ')
echo "  ✓ $HOOK_COUNT hooks → ~/.codex/hooks/"

# ── 5. hooks.json ─────────────────────────────────────────
echo "[5/7] Configuring hooks..."

# Back up existing hooks.json if non-empty
if [ -f "$CODEX_DIR/hooks.json" ] && [ -s "$CODEX_DIR/hooks.json" ]; then
  EXISTING=$(cat "$CODEX_DIR/hooks.json")
  if [ "$EXISTING" != "{}" ]; then
    cp "$CODEX_DIR/hooks.json" "$CODEX_DIR/hooks.json.backup"
    echo "  ⚠ Existing hooks.json backed up to ~/.codex/hooks.json.backup"
  fi
fi

cat > "$CODEX_DIR/hooks.json" << 'HOOKS_EOF'
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|resume",
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.codex/hooks/env-setup.sh",
            "timeout": 30,
            "statusMessage": "Loading God Setup..."
          }
        ]
      }
    ],

    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "if": "Bash(git push *)",
            "type": "command",
            "command": "$HOME/.codex/hooks/git-push-guard.sh",
            "timeout": 10,
            "statusMessage": "Push safety check..."
          }
        ]
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "if": "Bash(git commit *)",
            "type": "command",
            "command": "$HOME/.codex/hooks/pre-commit-check.sh",
            "timeout": 15,
            "statusMessage": "Pre-commit check..."
          }
        ]
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "if": "Bash(rm -rf *)",
            "type": "command",
            "command": "$HOME/.codex/hooks/destructive-guard.sh",
            "timeout": 5,
            "statusMessage": "Destructive cmd check..."
          }
        ]
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "if": "Bash(git reset --hard *)",
            "type": "command",
            "command": "$HOME/.codex/hooks/destructive-guard.sh",
            "timeout": 5,
            "statusMessage": "Destructive git check..."
          }
        ]
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "if": "Bash(git push --force *)",
            "type": "command",
            "command": "$HOME/.codex/hooks/force-push-guard.sh",
            "timeout": 5,
            "statusMessage": "Force push block..."
          }
        ]
      }
    ],

    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.codex/hooks/post-edit-track.sh",
            "timeout": 5,
            "statusMessage": "Tracking changes..."
          }
        ]
      }
    ],

    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.codex/hooks/stop-checklist.sh",
            "timeout": 10,
            "statusMessage": "Completion checklist..."
          }
        ]
      }
    ],

    "Notification": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.codex/hooks/notify.sh",
            "timeout": 5
          }
        ]
      }
    ]
  }
}
HOOKS_EOF

echo "  ✓ Hook config → ~/.codex/hooks.json"

# ── 6. config.toml ────────────────────────────────────────
echo "[6/7] Creating config.toml..."

if [ -f "$CODEX_DIR/config.toml" ] && [ -s "$CODEX_DIR/config.toml" ]; then
  cp "$CODEX_DIR/config.toml" "$CODEX_DIR/config.toml.backup"
  echo "  ⚠ Existing config.toml backed up to ~/.codex/config.toml.backup"
fi

cat > "$CODEX_DIR/config.toml" << 'CONFIG_EOF'
# Codex God Setup — Global Configuration
# Generated by codex-god-setup installer

# Default model for most tasks
model = "gpt-5.3-codex"

# Enable hooks and features
[features]
codex_hooks = true

# Model routing note:
# Agents specify their own model in frontmatter:
#   gpt-5.4-mini  = Lite tier (docs, formatting)
#   gpt-5.3-codex       = Standard tier (reviews, analysis, testing)
#   gpt-5.4            = Power tier (architecture, planning, GAN)
CONFIG_EOF

echo "  ✓ Config → ~/.codex/config.toml"

# ── 7. Global AGENTS.md ──────────────────────────────────
echo "[7/7] Creating global AGENTS.md..."

cat > "$CODEX_DIR/AGENTS.md" << 'AGENTS_EOF'
# Codex God Setup (Global)

Multi-agent orchestration system. 21 agents, 15 skills, 9 hooks — available in every project.

## Model Routing

| Tier | Model | Use For |
|------|-------|---------|
| Lite | gpt-5.4-mini | Docs, codemaps, formatting |
| Standard | gpt-5.3-codex | Reviews, analysis, testing, refactoring |
| Power | gpt-5.4 | Architecture, planning, GAN, eval, creative judgment |

**Default:** gpt-5.3-codex. Never gpt-5.4 for deterministic work. Never gpt-5.4-mini for judgment calls.

## Auto-Trigger Rules

| Condition | Agent | Priority |
|-----------|-------|----------|
| Any code written or modified | `code-reviewer` | HIGH |
| .ts/.tsx/.js/.jsx files changed | `typescript-reviewer` | HIGH |
| .py files changed | `python-reviewer` | HIGH |
| Build fails or type errors | `build-error-resolver` | CRITICAL |
| Auth, API, DB, or payment code touched | `security-reviewer` | CRITICAL |
| New feature planned | `planner` | HIGH |
| System design decision needed | `architect` | HIGH |
| Feature completed | `e2e-runner` | MEDIUM |
| Major feature merged | `doc-updater` | LOW |
| Performance regression | `performance-optimizer` | MEDIUM |

## Quick Reference

```
/review          /plan <feature>     /pipeline <feature>   /fix-build
/quick-fix <bug> /audit              /security-audit       /explore <area>
/optimize        /cleanup            /docs                 /pr-review <num>
/gan <prompt>    /seo-audit          /eval [project]
```

**Direct:** `Read agents/<name>.md and [task description]`

## Non-Negotiable Rules

- No hardcoded secrets — use environment variables
- Parameterized queries only — never string concatenation for SQL
- Validate all user input at system boundaries
- Auth check on every protected route
AGENTS_EOF

echo "  ✓ Global AGENTS.md created"

# ── Summary ────────────────────────────────────────────────
echo ""
echo "=== Installation Complete ==="
echo ""
echo "  ~/.codex/"
echo "  ├── AGENTS.md          ← Global instructions (loaded every session)"
echo "  ├── config.toml        ← Model & feature configuration"
echo "  ├── hooks.json         ← Hook configuration"
echo "  ├── agents/            ← $AGENT_COUNT agents"
echo "  ├── patterns/          ← $PATTERN_COUNT shared rules"
echo "  └── hooks/             ← $HOOK_COUNT hook scripts"
echo ""
echo "  ~/.agents/"
echo "  └── skills/            ← $SKILL_COUNT slash commands"
echo ""
echo "All agents, skills, hooks, and rules are now available in every project."
echo "Run 'codex' in any directory to start using them."
