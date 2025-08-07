# ------------------------------------------------------------------------------
# Development Tools - Language Version Managers
# ------------------------------------------------------------------------------

# Homebrew (Linux)
if [[ -x "/home/linuxbrew/.linuxbrew/bin/brew" ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Volta - JavaScript toolchain manager
export VOLTA_HOME="$HOME/.volta"
[[ -d "$VOLTA_HOME/bin" ]] && export PATH="$VOLTA_HOME/bin:$PATH"

# Go programming language
[[ -d "/usr/local/go/bin" ]] && export PATH="$PATH:/usr/local/go/bin"
[[ -d "$HOME/go/bin" ]] && export PATH="$PATH:$HOME/go/bin"

# Bun - JavaScript runtime
export BUN_INSTALL="$HOME/.bun"
[[ -d "$BUN_INSTALL/bin" ]] && export PATH="$BUN_INSTALL/bin:$PATH"

# Rust/Cargo
[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# Ruby - rbenv
if [[ -d "$HOME/.rbenv" ]]; then
    export PATH="$HOME/.rbenv/bin:$PATH"
    eval "$(rbenv init - zsh)"
fi

# Python - pyenv
if [[ -d "$HOME/.pyenv" ]]; then
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
fi

# Deno - JavaScript/TypeScript runtime
[[ -f "$HOME/.deno/env" ]] && source "$HOME/.deno/env"
export FPATH="$HOME/.zsh/completions:$FPATH"

# ------------------------------------------------------------------------------
# Application Specific
# ------------------------------------------------------------------------------

# JetBrains Toolbox
[[ -d "$HOME/.local/share/JetBrains/Toolbox/scripts" ]] && \
    export PATH="$PATH:$HOME/.local/share/JetBrains/Toolbox/scripts"

# Turso - SQLite for production
[[ -d "$HOME/.turso" ]] && export PATH="$PATH:$HOME/.turso"

# HashiCorp Vault
export VAULT_ADDR="https://vault.acole.dev"

# ------------------------------------------------------------------------------
# System Environment Variables
# ------------------------------------------------------------------------------

# Default editor
export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-nvim}"

# Language and locale
export LANG="${LANG:-en_US.UTF-8}"
export LC_ALL="${LC_ALL:-en_US.UTF-8}"

# Less pager options
export LESS="-R -F -X"

# Man pager with color support
export MANPAGER="less -R"
