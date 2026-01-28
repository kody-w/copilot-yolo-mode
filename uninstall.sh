#!/bin/bash

# Copilot YOLO Mode Uninstaller
# https://github.com/kody-w/copilot-yolo-mode

set -e

echo "🗑️  Uninstalling Copilot YOLO Mode..."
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

# Check if installed
if ! grep -q "Copilot CLI YOLO Mode" "$SHELL_RC" 2>/dev/null; then
    echo "⚠️  YOLO Mode not found in $SHELL_RC"
    exit 0
fi

# Create backup
cp "$SHELL_RC" "$SHELL_RC.backup.$(date +%s)"
echo "📦 Backup created: $SHELL_RC.backup.*"

# Remove the YOLO block (between the marker comments)
sed -i.tmp '/# =* *$/,/# Copilot CLI YOLO Mode/d' "$SHELL_RC" 2>/dev/null || true
sed -i.tmp '/yolo()/,/^}$/d' "$SHELL_RC" 2>/dev/null || true
sed -i.tmp '/alias copilot-yolo/d' "$SHELL_RC" 2>/dev/null || true
sed -i.tmp '/# =* *$/d' "$SHELL_RC" 2>/dev/null || true
rm -f "$SHELL_RC.tmp"

echo "✅ Removed YOLO Mode from $SHELL_RC"
echo ""
echo "🔄 Run this to apply changes:"
echo "   source $SHELL_RC"
echo ""
echo "👋 Thanks for trying YOLO Mode!"
