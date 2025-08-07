# ------------------------------------------------------------------------------
# FZF - Fuzzy Finder
# ------------------------------------------------------------------------------
if command -v fzf &> /dev/null; then
    eval "$(fzf --zsh)"

    # FZF configuration
    export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

    # Use fd if available for better performance
    if command -v fd &> /dev/null; then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    fi
fi

# ------------------------------------------------------------------------------
# Zoxide - Smarter cd command
# ------------------------------------------------------------------------------
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init --cmd cd zsh)"
fi

# ------------------------------------------------------------------------------
# TheFuck - Command correction
# ------------------------------------------------------------------------------
if command -v thefuck &> /dev/null; then
    eval "$(thefuck --alias)"
fi
