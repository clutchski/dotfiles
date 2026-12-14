#!/bin/bash
set -e

export DOTFILES_REPO="clutchski/dotfiles"

# A clean Mac has no git until the Xcode Command Line Tools are installed. The
# Homebrew installer installs them, so it must run before dottie clones the repo.
if [ "$(uname -s)" = "Darwin" ]; then
    find_brew() {
        command -v brew || ls /opt/homebrew/bin/brew /usr/local/bin/brew 2>/dev/null | head -n 1
    }

    BREW=$(find_brew || true)
    if [ -z "$BREW" ]; then
        echo "Installing Homebrew and the Xcode Command Line Tools..."
        installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
        # Under `curl | bash` stdin is the script, which makes the installer
        # non-interactive and unable to ask for the sudo password.
        /bin/bash -c "$installer" </dev/tty
        BREW=$(find_brew)
    fi

    # Put brew on PATH for dottie and its hooks.
    eval "$("$BREW" shellenv)"
fi

curl -fsSL https://raw.githubusercontent.com/clutchski/dottie/main/scripts/bootstrap.sh | bash
