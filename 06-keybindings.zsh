# ------------------------------------------------------------------------------
# Input Mode
# ------------------------------------------------------------------------------
# Use Emacs-style key bindings
bindkey -e

# ------------------------------------------------------------------------------
# History Navigation
# ------------------------------------------------------------------------------
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# ------------------------------------------------------------------------------
# Word Navigation
# ------------------------------------------------------------------------------
# Ctrl+Arrow keys for word navigation
bindkey "\e[1;5C" forward-word
bindkey "\e[1;5D" backward-word

# Alt+Arrow keys (alternative)
bindkey "\e[1;3C" forward-word
bindkey "\e[1;3D" backward-word

# ------------------------------------------------------------------------------
# Line Editing
# ------------------------------------------------------------------------------
bindkey '^a' beginning-of-line
bindkey '^e' end-of-line
bindkey '^k' kill-line
bindkey '^u' kill-whole-line

# ------------------------------------------------------------------------------
# Deletion
# ------------------------------------------------------------------------------
bindkey '^?' backward-delete-char
bindkey '^h' backward-delete-char
bindkey '^w' backward-kill-word
