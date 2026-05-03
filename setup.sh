#!/bin/bash

SKILL_DIR="$HOME/.claude/skills/go-init"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing go-init skill..."

# Create the skills directory
mkdir -p "$SKILL_DIR"

# Copy the SKILL.md file
cp "$SCRIPT_DIR/skills/go-init/SKILL.md" "$SKILL_DIR/"

# Copy the references directory
cp -r "$SCRIPT_DIR/skills/go-init/references" "$SKILL_DIR/"
echo ""
echo "Usage: /go-init"