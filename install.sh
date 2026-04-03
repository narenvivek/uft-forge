#!/bin/bash
# uft-forge full install script
# Installs all UFT Claude skills to ~/.claude/skills/

set -e

REPO_URL="https://github.com/narenvivek/uft-forge.git"
FORGE_DIR="$HOME/.claude/forge"
SKILLS_DIR="$HOME/.claude/skills"

echo "🔨 uft-forge installer"
echo "----------------------"

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Clone or update the forge repo
if [ -d "$FORGE_DIR/.git" ]; then
  echo "→ Updating existing forge install..."
  cd "$FORGE_DIR" && git pull --quiet
else
  echo "→ Cloning uft-forge..."
  git clone --quiet "$REPO_URL" "$FORGE_DIR"
fi

# Symlink all skill packs
echo "→ Linking skills..."
for pack_dir in "$FORGE_DIR/skills"/*/; do
  pack_name=$(basename "$pack_dir")
  for skill_dir in "$pack_dir"*/; do
    skill_name=$(basename "$skill_dir")
    target="$SKILLS_DIR/$skill_name"
    if [ -L "$target" ]; then
      rm "$target"
    fi
    ln -sf "$skill_dir" "$target"
    echo "   ✓ $pack_name/$skill_name"
  done
done

echo ""
echo "✅ Done. $(ls "$SKILLS_DIR" | wc -l | tr -d ' ') skills installed."
echo ""
echo "To update skills in the future, run:"
echo "  cd $FORGE_DIR && git pull"
