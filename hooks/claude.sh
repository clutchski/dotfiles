#!/bin/bash
# Claude Code installation (homebrew version isn't auto-updated)

if [[ "$DOTTIE_DRY_RUN" == "true" ]]; then
    echo "[dry-run] $(basename "$0")"
    exit 0
fi

# A fresh install is not on PATH until the next shell.
claude_installed() {
    command -v claude &>/dev/null || [[ -x "$HOME/.local/bin/claude" ]]
}

case "$1" in
    pre-link)
        if ! claude_installed; then
            echo "Installing Claude Code..."
            curl -fsSL https://claude.ai/install.sh | bash
        fi
        ;;
    status)
        claude_installed
        ;;
esac
