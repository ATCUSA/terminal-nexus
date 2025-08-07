# 🚀 ZSH Configuration - Quick Reference

## 📍 Quick Navigation

```bash
# Jump to config directory
cd ~/.config/zsh

# Edit main config
vim ~/.zshrc

# Edit specific module
vim ~/.config/zsh/03-aliases.zsh

# Reload configuration
source ~/.zshrc
# or shorter
exec zsh
```

## ⌨️ Essential Keyboard Shortcuts

### Navigation
| Shortcut | Action |
|----------|--------|
| `Ctrl+A` | Move to beginning of line |
| `Ctrl+E` | Move to end of line |
| `Ctrl+←/→` | Move word by word |
| `Alt+←/→` | Move word by word (alternative) |
| `Ctrl+U` | Clear entire line |
| `Ctrl+K` | Clear from cursor to end |
| `Ctrl+W` | Delete word backward |
| `Ctrl+L` | Clear screen |

### History
| Shortcut | Action |
|----------|--------|
| `Ctrl+R` | Fuzzy search history (FZF) |
| `Ctrl+P` | Previous command in history |
| `Ctrl+N` | Next command in history |
| `↑/↓` | Navigate history |
| `!!` | Last command |
| `!$` | Last argument of previous command |
| `!*` | All arguments of previous command |

### FZF Specific
| Shortcut | Action |
|----------|--------|
| `Ctrl+T` | Fuzzy file search |
| `Alt+C` | Fuzzy directory change |
| `**<Tab>` | Trigger FZF completion |

### Special
| Shortcut | Action |
|----------|--------|
| `ESC ESC` | Prepend sudo to command |
| `Ctrl+Z` | Suspend current process |
| `fg` | Resume suspended process |

## 🎯 Common Tasks

### 🔧 Built-in Management Functions
Use these convenient functions (all support `--help`):

```bash
# Core management
zsh-reload          # Reload config without restart
zsh-update          # Update Zinit and all plugins
zsh-update --all    # Also update Oh My Posh and system tools  
zsh-clean           # Clear cache files
zsh-test            # Test configuration syntax
zsh-time            # Measure startup performance (3 runs)
zsh-time 5          # Measure with 5 runs
mdview README.md    # View markdown with smart rendering

# Backup system
zsh-backup          # Create backup (zsh/all/quick)
zsh-backup-list     # Show all backups
zsh-restore <name>  # Restore from backup
zsh-backup-clean 5  # Keep 5 recent backups
zsh-backup-diff <name> # Compare configurations

# Git operations
zsh-git status      # Check config repo status
zsh-git commit      # Commit changes
zsh-git push        # Push to remote
zsh-git sync        # Pull and push
```

### 📚 Getting Help
```bash
# Detailed help for any function
zsh-backup --help
zsh-restore --help
zsh-git --help
# ... all functions support --help
```

### Manual Operations (if needed)
```bash
# Update Zinit manually
zinit self-update
zinit update --all

# Clear cache manually
rm -rf ~/.cache/zsh/zcompdump*
exec zsh

# Remove compiled files
rm -rf ~/.config/zsh/*.zwc

# Check startup time
time zsh -i -c exit

# Profile startup (detailed)
zsh -xv 2>&1 | ts -i "%.s" > startup.log
```

### Plugin Management
```bash
# List loaded plugins
zinit list

# Load a plugin manually
zinit load user/plugin

# Unload a plugin
zinit unload user/plugin

# Delete a plugin
zinit delete user/plugin

# Clean unused plugins
zinit delete --clean
```

## 🔧 Debugging

### Enable Debug Mode
```bash
# Temporary debug session
zsh -xv

# Enable tracing in current session
setopt XTRACE VERBOSE

# Disable tracing
unsetopt XTRACE VERBOSE
```

### Check Configuration
```bash
# Verify syntax
zsh -n ~/.zshrc

# List all options
setopt

# List all aliases
alias

# List all functions
functions

# List all environment variables
env | sort
```

### Common Issues & Fixes

#### Slow Startup
```bash
# 1. Profile startup
echo "zmodload zsh/zprof" >> ~/.zshrc
# (restart shell)
zprof
# (remove the line after profiling)

# 2. Disable problematic plugins
# Comment out in 01-zinit.zsh

# 3. Clear cache
rm -rf ~/.cache/zsh/*
```

#### Broken Completions
```bash
# Rebuild completions
rm -f ~/.zcompdump*
rm -rf ~/.cache/zsh/zcompdump*
autoload -Uz compinit && compinit
zinit cdreplay
```

#### Command Not Found
```bash
# Rehash commands
rehash

# Check PATH
echo $PATH | tr ':' '\n'

# Find command location
which command_name
type command_name
```

## 📊 Performance Tips

### Lazy Loading
Add to slow plugins in `01-zinit.zsh`:
```bash
zinit ice wait lucid
zinit light author/plugin
```

### Turbo Mode
For plugins needed after prompt:
```bash
zinit ice wait'0a' lucid
zinit light author/plugin
```

For plugins needed after 1 second:
```bash
zinit ice wait'1' lucid
zinit light author/plugin
```

### Conditional Loading
```bash
# Load only if command exists
zinit ice wait lucid has'git'
zinit load plugin

# Load only on specific OS
zinit ice wait lucid if'[[ "$OSTYPE" == "darwin"* ]]'
zinit load macos-plugin
```

## 🎨 Customization Examples

### Add New Alias
```bash
# Edit aliases file
vim ~/.config/zsh/03-aliases.zsh

# Add your alias
alias myproject='cd ~/projects/myapp && code .'

# Reload
source ~/.zshrc
```

### Add Custom Function
```bash
# Edit functions file
vim ~/.config/zsh/04-functions.zsh

# Add function
gitpush() {
    git add -A
    git commit -m "$1"
    git push
}

# Reload and use
source ~/.zshrc
gitpush "My commit message"
```

### Change Prompt Theme
```bash
# List available themes
oh-my-posh config export

# Preview a theme
oh-my-posh config write --config ~/.config/ohmyposh/mytheme.json

# Edit prompt config
vim ~/.config/zsh/08-prompt.zsh
# Change the theme path
```

### Add Private Environment Variables
```bash
# Edit local config (git-ignored)
vim ~/.config/zsh/99-local.zsh

# Add your secrets
export API_KEY="secret-key-here"
export DATABASE_URL="postgresql://..."

# Reload
source ~/.zshrc
```

## 📦 Recommended Tools Installation

### macOS (Homebrew)
```bash
# Core tools
brew install eza fzf fd ripgrep bat mdcat zoxide

# Development
brew install git gh vim neovim tmux

# System
brew install btop ncdu tldr

# Fun
brew install figlet lolcat

# Prompt
brew install jandedobbeleer/oh-my-posh/oh-my-posh
```

### Ubuntu/Debian
```bash
# Add repositories if needed
sudo add-apt-repository ppa:neovim-ppa/stable

# Core tools
sudo apt update
sudo apt install eza fzf fd-find ripgrep bat zoxide
# Install mdcat via cargo (if Rust is available)
cargo install mdcat

# Development
sudo apt install git vim neovim tmux

# System
sudo apt install btop ncdu tldr

# Fun
sudo apt install figlet lolcat

# Manual installs
# Oh My Posh
curl -s https://ohmyposh.dev/install.sh | bash -s
```

### Arch Linux
```bash
# Most tools available in official repos or AUR
yay -S eza fzf fd ripgrep bat mdcat zoxide \
    git github-cli neovim tmux \
    btop ncdu tldr \
    figlet lolcat \
    oh-my-posh
```

## 🔗 Useful Commands Cheatsheet

### File Operations with eza
```bash
l           # Basic listing with icons
ll          # Long format
la          # Include hidden files
lt          # Tree view
lta         # Tree view with hidden files
ll -s size  # Sort by size
ll -s time  # Sort by modification time
```

### Directory Navigation with zoxide
```bash
cd foo      # Smart jump to foo directory
cd -        # Go to previous directory
cd ..       # Go up one level
cd ~/       # Go to home
cdi         # Interactive selection (if configured)
```

### Search with ripgrep
```bash
rg "pattern"                 # Search in current directory
rg -i "pattern"             # Case insensitive
rg -A 2 -B 2 "pattern"      # Show 2 lines before/after
rg --type py "pattern"      # Search only Python files
rg -l "pattern"             # List only filenames
```

### Find with fd
```bash
fd pattern              # Find files/dirs matching pattern
fd -t f pattern        # Find only files
fd -t d pattern        # Find only directories
fd -H pattern          # Include hidden files
fd -e txt pattern      # Find by extension
```

## 🔄 Git Shortcuts (from OMZ git plugin)

```bash
# Status
gst         # git status
gss         # git status -s

# Adding
ga          # git add
gaa         # git add --all

# Committing
gc          # git commit -v
gc!         # git commit -v --amend
gcmsg       # git commit -m

# Pushing/Pulling
gp          # git push
gl          # git pull
gup         # git pull --rebase

# Branching
gb          # git branch
gco         # git checkout
gcb         # git checkout -b

# Diffing
gd          # git diff
gdca        # git diff --cached

# Logging
glg         # git log --stat
glo         # git log --oneline
gloga       # git log --oneline --decorate --graph --all
```

## 🚨 Emergency Fixes

### Can't Start ZSH
```bash
# Start with no config
zsh -f

# Start with default config
zsh --no-rcs

# Fix from bash
bash
mv ~/.zshrc ~/.zshrc.broken
# Then fix the issue
```

### Reset Everything
```bash
# Complete reset (from bash)
bash
rm -rf ~/.config/zsh
rm -f ~/.zshrc
rm -rf ~/.local/share/zinit
rm -rf ~/.cache/zsh
# Then reinstall
```

### Restore from Backup
```bash
# List backups
ls -la ~/.zsh-backup-*

# Restore specific backup
cp ~/.zsh-backup-20240101-120000/.zshrc ~/
cp -r ~/.zsh-backup-20240101-120000/zsh-config/* ~/.config/zsh/
```

## 📚 Learning Resources

### Official Documentation
- [ZSH Documentation](https://zsh.sourceforge.io/Doc/)
- [Zinit Wiki](https://github.com/zdharma-continuum/zinit/wiki)
- [Oh My Posh Docs](https://ohmyposh.dev/docs)

### Tutorials & Guides
- [ZSH Tips & Tricks](https://www.sitepoint.com/zsh-tips-tricks/)
- [Mastering ZSH](https://github.com/rothgar/mastering-zsh)
- [Awesome ZSH](https://github.com/unixorn/awesome-zsh-plugins)

### Community
- [r/zsh on Reddit](https://www.reddit.com/r/zsh/)
- [ZSH Users Mailing List](https://www.zsh.org/mla/)
- [Stack Overflow - ZSH Tag](https://stackoverflow.com/questions/tagged/zsh)

---

**Pro Tip:** Keep this file open in a terminal tab for quick reference:
```bash
less ~/.config/zsh/QUICK_REFERENCE.md
# or with markdown rendering if you have mdcat installed
mdview ~/.config/zsh/QUICK_REFERENCE.md
# or with syntax highlighting if you have bat installed  
bat ~/.config/zsh/QUICK_REFERENCE.md
```
