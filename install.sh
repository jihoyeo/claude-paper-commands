#!/bin/bash
# Install Claude Code paper commands

set -e

COMMANDS_DIR="$HOME/.claude/commands"

echo "📄 Installing Claude Code paper commands..."

mkdir -p "$COMMANDS_DIR"

# Download the command file
REPO_URL="https://raw.githubusercontent.com/jihoyeo/claude-paper-commands/main/commands"
curl -sL "$REPO_URL/new-paper.md" -o "$COMMANDS_DIR/new-paper.md"

echo "✅ Installed! Use '/user:new-paper' in Claude Code to create a new paper project."
echo ""
echo "Example:"
echo '  /user:new-paper 제목: "My Paper Title", 저널: "TRC"'
