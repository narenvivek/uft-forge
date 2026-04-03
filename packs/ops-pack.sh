#!/bin/bash
# UFT Operations Pack — installs all operations and shared skills
set -e
REPO_URL="https://github.com/narenvivek/uft-forge.git"
FORGE_DIR="$HOME/.claude/forge"
SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$SKILLS_DIR"
if [ -d "$FORGE_DIR/.git" ]; then
  cd "$FORGE_DIR" && git pull --quiet
else
  git clone --quiet "$REPO_URL" "$FORGE_DIR"
fi
echo "Installing Operations Pack..."
for skill_dir in "$FORGE_DIR/skills/operations"/*/; do
  skill_name=$(basename "$skill_dir")
  ln -sf "$skill_dir" "$SKILLS_DIR/$skill_name"
  echo "  ✓ $skill_name"
done
for skill_dir in "$FORGE_DIR/skills/shared"/*/; do
  skill_name=$(basename "$skill_dir")
  ln -sf "$skill_dir" "$SKILLS_DIR/$skill_name"
  echo "  ✓ $skill_name (shared)"
done
echo "✅ Operations Pack installed."
