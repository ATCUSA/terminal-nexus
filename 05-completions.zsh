# ------------------------------------------------------------------------------
# Initialize Completion System
# ------------------------------------------------------------------------------
autoload -Uz compinit
compinit -d "${XDG_CACHE_HOME}/zsh/zcompdump-${ZSH_VERSION}"

# ------------------------------------------------------------------------------
# Completion Styling
# ------------------------------------------------------------------------------
# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Colored completion (using LS colors)
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Disable default menu behavior (fzf-tab handles this)
zstyle ':completion:*' menu no

# FZF-tab preview configuration
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always --icons $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --color=always --icons $realpath'

# ------------------------------------------------------------------------------
# Additional Completions
# ------------------------------------------------------------------------------
# Bun completions
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"

# rbenv completions
[[ -d "$HOME/.rbenv/completions" ]] && FPATH="$HOME/.rbenv/completions:$FPATH"

# Deno completions (already added to FPATH in environment.zsh)

# Rebuild completion cache
zinit cdreplay -q
