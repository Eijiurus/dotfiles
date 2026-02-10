# Environment variables and PATH configuration

export PATH="$PATH:/opt/nvim-linux-x86_64/bin"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
# [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# pnpm
export PNPM_HOME="/home/jerrysu/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Created by `pipx` on 2026-01-05 06:32:16
export PATH="$PATH:/home/jerrysu/.local/bin"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# kitty
export PATH="$HOME/.local/kitty.app/bin:$PATH"

# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

case ":$PATH:" in
    *:/home/jerrysu/.juliaup/bin:*)
        ;;

    *)
        export PATH=/home/jerrysu/.juliaup/bin${PATH:+:${PATH}}
        ;;
esac

# <<< juliaup initialize <<<

# Claude Code config
export ANTHROPIC_MODEL=claude-opus-4-6

# set nvim as default editor
export EDITOR=nvim
export VISUAL=nvim

# Rust
source "$HOME/.cargo/env"

# Flutter
export PATH="$HOME/flutter/bin:$PATH"
