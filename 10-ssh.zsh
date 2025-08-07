# ------------------------------------------------------------------------------
# SSH Agent Setup
# ------------------------------------------------------------------------------
# Start SSH agent if not running
if ! pgrep -x ssh-agent > /dev/null; then
    eval "$(ssh-agent -s)" > /dev/null
fi

# Add default SSH key if it exists and isn't already added
SSH_KEY="$HOME/.ssh/id_ed25519"
if [[ -f "$SSH_KEY" ]]; then
    ssh-add -l 2>/dev/null | grep -q "$(ssh-keygen -lf $SSH_KEY.pub | awk '{print $2}')" || \
        ssh-add "$SSH_KEY" 2>/dev/null
fi
