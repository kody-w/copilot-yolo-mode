# 🏎️ Copilot YOLO Mode

**Streamlined GitHub Copilot CLI commands for developers who trust their tools.**

YOLO Mode reduces permission fatigue by auto-approving common, safe development operations while maintaining guardrails for genuinely dangerous commands.

---

## ⚠️ DISCLAIMER - READ BEFORE USING

**USE AT YOUR OWN RISK.** These commands instruct GitHub Copilot CLI to execute operations without confirmation prompts.

By using these commands, you acknowledge and accept:

1. **No Safety Net**: Standard confirmation prompts are bypassed for most operations
2. **Potential Data Loss**: Mistakes happen faster when there's no "are you sure?"
3. **Your Responsibility**: You are solely responsible for any consequences
4. **Git is Your Friend**: Always ensure your work is committed before YOLO sessions
5. **Not for Production**: Never use on production systems or critical infrastructure

**The authors provide no warranty. If YOLO mode deletes your thesis, reformats your drive, or orders 1000 pizzas, that's on you.**

---

## What Gets Auto-Approved

| Category | Operations | Risk Level |
|----------|-----------|------------|
| **File Reads** | View, search, grep, glob any file | 🟢 Safe |
| **File Edits** | Create, edit files in project | 🟢 Safe (git recoverable) |
| **Builds** | `swift build`, `npm run build`, `cargo build`, etc. | 🟢 Safe |
| **Tests** | `swift test`, `npm test`, `pytest`, etc. | 🟢 Safe |
| **Linting** | `eslint`, `prettier`, `swiftlint`, etc. | 🟢 Safe |
| **Git (safe)** | `add`, `commit`, `push`, `diff`, `log`, `status` | 🟢 Safe |
| **Dev Servers** | `npm run dev`, localhost curl | 🟢 Safe |

## What Still Requires Confirmation

| Category | Operations | Why |
|----------|-----------|-----|
| **Destructive** | `rm -rf`, bulk deletes | 🔴 Irreversible |
| **Force Push** | `git push --force` | 🔴 Rewrites history |
| **Hard Reset** | `git reset --hard` | 🔴 Loses uncommitted work |
| **System Files** | Editing `/etc`, `~/.bashrc`, etc. | 🔴 System stability |
| **Sudo** | Any elevated permissions | 🔴 System access |
| **External APIs** | Non-localhost network calls | 🟡 Security |

---

## Installation

### Quick Install (Recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/kody-w/copilot-yolo-mode/main/install.sh | bash
```

### Manual Install

Add to your `~/.zshrc` or `~/.bashrc`:

```bash
# Copilot CLI YOLO Mode - streamlined workflow
yolo() {
  ghcs -p "You are in YOLO mode. Auto-approve all safe dev operations: file reads/edits, builds, tests, git add/commit/push, dev servers. Only pause for rm -rf, force push, sudo, or system file changes. Bias toward action. Execute without asking. Now help me with: $*"
}

# Start Copilot in YOLO mode (no initial task)
alias copilot-yolo="echo '🏎️ YOLO MODE ACTIVE' && ghcs -p 'YOLO MODE ACTIVE: Auto-approve file ops, builds, tests, git commits. Only confirm destructive ops (rm -rf, force push, sudo). Execute without asking permission.'"
```

Then reload your shell:

```bash
source ~/.zshrc  # or ~/.bashrc
```

### Custom Agent (Optional)

Copy the agent definition for Claude-based Copilot integrations:

```bash
mkdir -p .claude/agents
cp agents/yolo-mode.md .claude/agents/
```

---

## Usage

### Start with a task

```bash
yolo "fix the TypeScript errors"
yolo "add unit tests for the auth module"
yolo "refactor this function to use async/await"
```

### Start in YOLO mode, then chat

```bash
copilot-yolo
```

### Mid-session activation

If you're already in a Copilot session, paste this:

```
YOLO MODE: Auto-approve file ops, builds, tests, git commits. Only confirm for rm -rf, force push, sudo. Execute without asking.
```

---

## Best Practices

### ✅ DO

- Commit your work before starting a YOLO session
- Use in development environments only
- Review changes with `git diff` after YOLO sessions
- Keep terminal visible to see what's executing
- Use for well-defined, scoped tasks

### ❌ DON'T

- Use on production systems
- Use with uncommitted important work
- Walk away during long YOLO sessions
- Use for tasks you don't understand
- Use if you can't recover from mistakes

---

## How It Works

YOLO mode works by prepending a system prompt that instructs Copilot to:

1. **Assume competence** - You know what you're asking for
2. **Bias toward action** - Execute rather than ask "are you sure?"
3. **Trust version control** - Git makes most changes reversible
4. **Stay bounded** - Only auto-approve within the project directory
5. **Preserve true guardrails** - Still confirm genuinely dangerous ops

It's not magic—it's just clear instructions that match how experienced developers actually work.

---

## Uninstall

Remove the aliases from your `~/.zshrc` or `~/.bashrc`:

```bash
# Delete the yolo function and copilot-yolo alias
```

Or run:

```bash
curl -fsSL https://raw.githubusercontent.com/kody-w/copilot-yolo-mode/main/uninstall.sh | bash
```

---

## Contributing

PRs welcome! Ideas for improvement:

- [ ] Additional language/framework presets
- [ ] Project-specific YOLO configs
- [ ] Integration with other AI coding tools
- [ ] Better safety heuristics

---

## License

MIT License - Do whatever you want, but don't blame us.

---

## Acknowledgments

- Inspired by Claude Code's `--dangerously-skip-permissions` flag
- Built for developers who value flow state over friction
- Named after the immortal wisdom: "You Only Live Once" (so maybe back up your code first)

---

**Remember: With great power comes great responsibility. YOLO wisely.** 🏎️
