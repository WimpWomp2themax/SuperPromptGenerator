#!/bin/sh
set -e
src="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$HOME/.claude/commands" "$HOME/.config/opencode/commands" "$HOME/.agents/skills"
cp "$src"/claude/*.md "$HOME/.claude/commands/"
cp "$src"/opencode/*.md "$HOME/.config/opencode/commands/"
cp -R "$src"/codex/. "$HOME/.agents/skills/"

echo "Installed Super Prompt Generator for Claude Code, OpenCode, and Codex."
echo "Restart your agents, then try:"
echo "  Claude Code / OpenCode: /superprompt <your prompt>"
echo "  Codex:                  \$superprompt <your prompt>"
