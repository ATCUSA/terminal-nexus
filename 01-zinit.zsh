# ------------------------------------------------------------------------------
# Zinit Installation
# ------------------------------------------------------------------------------
# Install Zinit if not present
ZINIT_HOME="${XDG_DATA_HOME}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$(dirname $ZINIT_HOME)"
    command git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

# Source Zinit
source "$ZINIT_HOME/zinit.zsh"

# ------------------------------------------------------------------------------
# Zinit Annexes
# ------------------------------------------------------------------------------
# Load Zinit annexes for extended functionality
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

# ------------------------------------------------------------------------------
# Plugins
# ------------------------------------------------------------------------------
# Essential ZSH plugins for better shell experience

# Syntax highlighting - must be loaded after all widgets
zinit ice wait lucid atload"_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

# Additional completions
zinit ice wait lucid blockf atpull'zinit creinstall -q .'
zinit light zsh-users/zsh-completions

# FZF tab completion
zinit ice wait lucid
zinit light Aloxaf/fzf-tab

# Load syntax highlighting last
zinit ice wait lucid atinit"zpcompinit; zpcdreplay"
zinit light zsh-users/zsh-syntax-highlighting

# ------------------------------------------------------------------------------
# Oh My Zsh Library and Plugins
# ------------------------------------------------------------------------------
# Load useful OMZ libraries
zinit snippet OMZL::functions.zsh
zinit snippet OMZL::misc.zsh

# Load OMZ plugins (these are actual plugins, not snippets)
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found
zinit snippet OMZP::colored-man-pages
zinit snippet OMZP::extract
zinit snippet OMZP::encode64

# These provide additional functionality
zinit ice wait lucid
zinit snippet OMZP::web-search

zinit ice wait lucid
zinit snippet OMZP::bgnotify

zinit ice wait lucid
zinit snippet OMZP::jsontools

zinit ice wait lucid
zinit snippet OMZP::aliases
