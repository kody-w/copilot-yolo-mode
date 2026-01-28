#!/bin/bash

# Copilot YOLO Mode Installer
# https://github.com/kody-w/copilot-yolo-mode

set -e

echo "🏎️  Installing Copilot YOLO Mode..."
echo ""

# Detect shell config file
if [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
else
    echo "❌ Could not find .zshrc or .bashrc"
    exit 1
fi

# Check if already installed
if grep -q "Copilot CLI YOLO Mode" "$SHELL_RC" 2>/dev/null; then
    echo "⚠️  YOLO Mode already installed in $SHELL_RC"
    echo "   Run 'source $SHELL_RC' to reload if needed."
    exit 0
fi

# Add the aliases
cat >> "$SHELL_RC" << 'EOF'

# =============================================================================
# Copilot CLI YOLO Mode - streamlined workflow (USE AT YOUR OWN RISK)
# https://github.com/kody-w/copilot-yolo-mode
# =============================================================================

# Start Copilot with YOLO mode + a task
yolo() {
  if [ -z "$1" ]; then
    echo "🏎️  YOLO MODE - Usage: yolo \"your task here\""
    echo "   Example: yolo \"fix the build errors\""
    return 1
  fi
  ghcs -p "You are in YOLO mode. Auto-approve all safe dev operations: file reads/edits, builds, tests, git add/commit/push, dev servers. Only pause for rm -rf, force push, sudo, or system file changes. Bias toward action. Execute without asking. Now help me with: $*"
}

# Start Copilot in YOLO mode (interactive, no initial task)
alias copilot-yolo="echo '🏎️ YOLO MODE ACTIVE - Execute without asking. Confirm only for destructive ops.' && ghcs -p 'YOLO MODE ACTIVE: Auto-approve file ops, builds, tests, git commits. Only confirm destructive ops (rm -rf, force push, sudo). Execute without asking permission.'"

# =============================================================================
EOF

echo "✅ Installed to $SHELL_RC"
echo ""
echo "📋 Commands added:"
echo "   yolo \"task\"     - Start Copilot with YOLO mode + your task"
echo "   copilot-yolo    - Start Copilot in YOLO mode (interactive)"
echo ""
echo "⚠️  REMINDER: Use at your own risk. Always commit before YOLO sessions."
echo ""
echo "🔄 Run this to start using now:"
echo "   source $SHELL_RC"
echo ""
echo "🏎️  YOLO responsibly!"
