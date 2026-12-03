#!/usr/bin/env bash

# Environment variables
export PNPM_HOME="$HOME/Library/pnpm"
# PATH precedence (highest first): mise (added later by `mise activate`),
# user bins, Homebrew, system. Build lowest priority first, prepending each.
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
for _d in "$PNPM_HOME" ~/go/bin ~/.cargo/bin ~/.local/bin ~/.bin; do
    [ -d "$_d" ] || continue
    case ":$PATH:" in
        *":$_d:"*) ;;
        *) PATH="$_d:$PATH" ;;
    esac
done
unset _d
export PATH

export PYTHONSTARTUP=~/.pythonrc

if command -v nvim >/dev/null 2>&1; then
    alias vim=nvim
    export EDITOR=nvim
else
    export EDITOR=vim
fi

if ls --color=auto / >/dev/null 2>&1; then
    alias ls='ls --color=auto'
else
    alias ls='ls -G'
fi

alias ll='ls -lh'
alias la='ls -lah'

export SCREENDIR=~/.screen
export HISTFILE=~/.histfile
export HISTSIZE=1000
export SAVEHIST=1000
export VIRTUAL_ENV_DISABLE_PROMPT=true

# worktrunk (wt) shell integration
# https://github.com/max-sixty/worktrunk
if command -v wt >/dev/null 2>&1; then
    eval "$(command wt config shell init zsh)"
fi
