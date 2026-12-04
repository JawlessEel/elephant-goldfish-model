#!/usr/bin/env zsh
set -euo pipefail

REPO="/Volumes/MacMoneyMakerSSD/Ai_apps/elephant-goldfish-model"
PLUGIN_DIR="$HOME/.gemini/config/plugins/egm"
CUSTOM_SKILL="egm-skill-architect"
FORCE_PLUGIN_SYNC=0

for arg in "$@"; do
  case "$arg" in
    --sync-plugin) FORCE_PLUGIN_SYNC=1 ;;
  esac
done

cd "$REPO"

echo "==> Checking upstream google/elephant-goldfish-model..."
git fetch --tags --prune origin --quiet

BEFORE_SHA=$(git rev-parse --short HEAD)
BEHIND=$(git rev-list --count HEAD..origin/main)
LATEST_TAG=$(git tag --sort=-creatordate | head -n 1 || echo "none")
UPDATED=0

if [[ "$BEHIND" -gt 0 ]]; then
  echo "==> Local main ($BEFORE_SHA) is behind origin/main by $BEHIND commit(s). Updating..."
  STASHED=0
  if ! git diff --quiet -- scripts/pack_plugin.py; then
    STAMP=$(date +"%Y%m%d-%H%M%S")
    git stash push -m "auto-sync-${STAMP}-pack_plugin" -- scripts/pack_plugin.py >/dev/null
    STASHED=1
  fi

  if ! git pull --ff-only origin main; then
    echo "ERROR: git pull --ff-only failed. Stopping without modifying history." >&2
    exit 2
  fi
  UPDATED=1

  if [[ "$STASHED" -eq 1 ]]; then
    python3 - "$CUSTOM_SKILL" << 'PY_EOF'
import re, sys
from pathlib import Path

skill = sys.argv[1]
p = Path("scripts/pack_plugin.py")
text = p.read_text(encoding="utf-8")
if f'"{skill}"' not in text:
    m = re.search(r'(SKILLS\s*=\s*\([\s\S]*?)(\n\))', text)
    if not m:
        print("ERROR: Could not locate SKILLS tuple in scripts/pack_plugin.py", file=sys.stderr)
        sys.exit(3)
    body = m.group(1).rstrip()
    if not body.endswith(","):
        body += ","
    new_block = f'{body}\n    "{skill}",{m.group(2)}'
    p.write_text(text[:m.start()] + new_block + text[m.end():], encoding="utf-8")
    print(f"==> Re-applied {skill} to scripts/pack_plugin.py")
PY_EOF
  fi
else
  echo "==> Already current with origin/main ($BEFORE_SHA, latest tag: $LATEST_TAG)."
fi

AFTER_SHA=$(git rev-parse --short HEAD)

echo "==> Checking Python .venv and dependencies..."
if [[ ! -x ".venv/bin/python" ]]; then
  python3 -m venv .venv
fi

REQ_STAMP=".venv/.pyproject_sha256"
CUR_SHA=$(shasum -a 256 pyproject.toml | awk '{print $1}')
PREV_SHA=$(cat "$REQ_STAMP" 2>/dev/null || echo "")

if [[ ! -x ".venv/bin/pytest" || ! -x ".venv/bin/ruff" || "$CUR_SHA" != "$PREV_SHA" ]]; then
  .venv/bin/python -m pip install --quiet --upgrade "pip>=25.1"
  .venv/bin/python -m pip install --quiet --group test --group lint
  echo "$CUR_SHA" > "$REQ_STAMP"
  echo "==> Installed/updated .venv dependencies (test + lint)."
else
  echo "==> .venv dependencies are up to date."
fi

PLUGIN_STAMP="$PLUGIN_DIR/.egm_source_sha"
INSTALLED_SHA=$(cat "$PLUGIN_STAMP" 2>/dev/null || echo "")

if [[ "$UPDATED" -eq 1 || "$FORCE_PLUGIN_SYNC" -eq 1 || "$INSTALLED_SHA" != "$AFTER_SHA" ]]; then
  echo "==> Syncing Antigravity plugin bundle to $PLUGIN_DIR..."
  mkdir -p "$PLUGIN_DIR"
  rsync -a --delete \
    --include='/plugin.json' \
    --include='/README.md' \
    --include='/LICENSE' \
    --include='/skills/***' \
    --include='/agents/***' \
    --include='/resources/***' \
    --include='/docs/***' \
    --include='/assets/***' \
    --exclude='*' \
    "$REPO/" "$PLUGIN_DIR/"
  echo "$AFTER_SHA" > "$PLUGIN_STAMP"
  echo "==> Synced $PLUGIN_DIR to $AFTER_SHA."
else
  echo "==> Antigravity plugin bundle already matches $AFTER_SHA."
fi

echo "==> Verifying manifests, lint, and packaging..."
.venv/bin/ruff check .
.venv/bin/python - << 'PY_VERIFY'
import json, subprocess, tempfile
from pathlib import Path

for mf in ("plugin.json", ".claude-plugin/plugin.json", ".codex-plugin/plugin.json"):
    d = json.loads(Path(mf).read_text(encoding="utf-8"))
    print(f"  manifest {mf}: name={d.get('name')} version={d.get('version')}")

with tempfile.TemporaryDirectory() as td:
    for target in ("claude", "openai"):
        r = subprocess.run(
            [".venv/bin/python", "scripts/pack_plugin.py", "--target", target, "--output", td],
            capture_output=True, text=True, check=True
        )
        print(f"  pack {target}: OK")
PY_VERIFY

echo "==> Done. HEAD=$AFTER_SHA latest_tag=$LATEST_TAG updated=$UPDATED"
