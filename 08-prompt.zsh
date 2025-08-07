# ------------------------------------------------------------------------------
# Oh My Posh Prompt
# ------------------------------------------------------------------------------
if command -v oh-my-posh &> /dev/null; then
    eval "$(oh-my-posh init zsh --config ${XDG_CONFIG_HOME}/ohmyposh/zen.json)"
else
    # Fallback to simple prompt if oh-my-posh is not installed
    PS1='%F{green}%n@%m%f:%F{blue}%~%f$ '
fi
