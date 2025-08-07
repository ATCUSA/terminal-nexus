# 🚀 Modular ZSH Configuration

A modern, fast, and modular ZSH configuration with extensive plugin support, smart completions, and a beautiful prompt.

![ZSH Version](https://img.shields.io/badge/ZSH-5.8%2B-green)
![License](https://img.shields.io/badge/license-MIT-blue)
![Maintenance](https://img.shields.io/badge/maintained-yes-green)

## ✨ Features

- **🎯 Modular Design**: Split into logical modules for easy maintenance
- **⚡ Fast Startup**: Lazy-loaded plugins and optimized configuration
- **🎨 Beautiful Prompt**: Oh My Posh with custom theme
- **🔌 Rich Plugin Ecosystem**: Zinit plugin manager with OMZ compatibility
- **📝 Smart Completions**: FZF-powered fuzzy completion
- **🛠️ Developer Friendly**: Support for multiple languages and tools
- **🔒 XDG Compliant**: Follows XDG Base Directory specification

## 📋 Prerequisites

### Required
- **ZSH** >= 5.8
- **Git** (for plugin installation)

### Recommended Tools
```bash
# Modern CLI replacements
eza          # Better ls (with icons and git integration)
btop         # Better top/htop
fzf          # Fuzzy finder
zoxide       # Smarter cd
fd           # Better find (improves FZF performance)
ripgrep      # Better grep
bat          # Better cat with syntax highlighting
mdcat        # Markdown renderer (for .md files)
delta        # Better git diff

# Visual enhancements
figlet       # ASCII art text
lolcat       # Rainbow colored output
oh-my-posh   # Prompt theme engine
```

### Optional Development Tools
- **Node.js**: Volta, nvm, or native
- **Python**: pyenv
- **Ruby**: rbenv
- **Go**: Official installation
- **Rust**: rustup
- **Deno**: Official installation
- **Bun**: Official installation

## 🚀 Installation

### Quick Install

```bash
# Clone the repository
git clone https://github.com/ATCUSA/terminal-nexus.git ~/.config/zsh

# Backup existing configuration
[[ -f ~/.zshrc ]] && mv ~/.zshrc ~/.zshrc.backup

# Link the new configuration
ln -s ~/.config/zsh/.zshrc ~/.zshrc

# Install Zinit (plugin manager)
bash -c "$(curl --fail --show-error --silent --location https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"

# Restart your shell
exec zsh
```

### Manual Installation

1. **Create directory structure**:
```bash
mkdir -p ~/.config/zsh
mkdir -p ~/.cache/zsh
mkdir -p ~/.local/state/zsh
mkdir -p ~/.zsh/completions
```

2. **Copy configuration files**:
```bash
# Copy all module files to ~/.config/zsh/
cp *.zsh ~/.config/zsh/

# Copy main .zshrc to home
cp .zshrc ~/
```

3. **Install Oh My Posh** (for prompt):
```bash
# macOS
brew install jandedobbeleer/oh-my-posh/oh-my-posh

# Linux
curl -s https://ohmyposh.dev/install.sh | bash -s

# Or download binary from GitHub
```

4. **Restart your shell**:
```bash
exec zsh
```

## 📁 Directory Structure

```
~/.config/zsh/
├── 01-zinit.zsh         # Plugin manager and plugins
├── 02-environment.zsh   # Environment variables and PATH
├── 03-aliases.zsh       # Command aliases
├── 04-functions.zsh     # Custom shell functions
├── 05-completions.zsh   # Completion configuration
├── 06-keybindings.zsh   # Key binding configuration
├── 07-history.zsh       # History settings
├── 08-prompt.zsh        # Prompt configuration
├── 09-integrations.zsh  # External tool integrations
├── 10-ssh.zsh          # SSH agent configuration
├── 99-local.zsh        # Local/private settings (git-ignored)
├── README.md           # This file
├── .gitignore          # Git ignore rules
└── themes/             # Custom themes (optional)
    └── zen.json        # Oh My Posh theme

~/.cache/zsh/           # Completion cache
~/.local/state/zsh/     # History file
~/.zsh/completions/     # Additional completions
```

## ⚙️ Configuration

### Module Descriptions

| Module | Purpose | Customization Guide |
|--------|---------|-------------------|
| **01-zinit.zsh** | Plugin management | Add/remove plugins, change loading strategy |
| **02-environment.zsh** | PATH and env vars | Add tool paths, API keys (use 99-local for secrets) |
| **03-aliases.zsh** | Command shortcuts | Add personal aliases |
| **04-functions.zsh** | Shell functions | Add utility functions |
| **05-completions.zsh** | Tab completion | Modify completion behavior |
| **06-keybindings.zsh** | Keyboard shortcuts | Customize key bindings |
| **07-history.zsh** | Command history | Adjust history size/behavior |
| **08-prompt.zsh** | Shell prompt | Change prompt theme |
| **09-integrations.zsh** | Tool integrations | Configure FZF, zoxide, etc. |
| **10-ssh.zsh** | SSH agent | Manage SSH keys |
| **99-local.zsh** | Private settings | Machine-specific config |

### Adding Custom Configurations

1. **For private/sensitive data**, use `99-local.zsh`:
```bash
# ~/.config/zsh/99-local.zsh
export GITHUB_TOKEN="ghp_xxxxxxxxxxxx"
export AWS_ACCESS_KEY_ID="AKIA..."
alias work='cd ~/projects/work'
```

2. **For new plugins**, edit `01-zinit.zsh`:
```bash
# Add at the end of plugin section
zinit ice wait lucid
zinit light some-user/some-plugin
```

3. **For new aliases**, edit `03-aliases.zsh`:
```bash
# Development aliases
alias dc='docker-compose'
alias k='kubectl'
alias tf='terraform'
```

### Performance Tuning

#### Check startup time:
```bash
# Using built-in function (recommended)
zsh-time          # Measure startup performance
zsh-time 5        # Run 5 tests for better average

# Manual timing (if needed)
time zsh -i -c exit
```

#### Optimize slow plugins:
- Add `wait lucid` to defer loading
- Use `atload` for post-load hooks
- Consider alternatives to slow plugins

## 🔧 Troubleshooting

### Common Issues

#### Slow startup
```bash
# Test startup time
zsh-time          # Measure current performance

# Clear cache files  
zsh-clean         # Clean all cache files

# Profile manually (if needed)
zsh -xv 2>&1 | ts -i "%.s" > zsh-startup.log
```

#### Completions not working
```bash
# Clean cache (recommended)
zsh-clean         # Clear all cache files

# Manual rebuild (if needed)
rm -rf ~/.cache/zsh/zcompdump*
compinit -d ~/.cache/zsh/zcompdump-$ZSH_VERSION
```

#### Zinit not found
```bash
# Reinstall Zinit
rm -rf ~/.local/share/zinit
bash -c "$(curl --fail --show-error --silent --location https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"
```

#### Missing icons in terminal
- Install a Nerd Font: https://www.nerdfonts.com/
- Configure your terminal to use the Nerd Font

### Debug Mode

Enable debug output:
```bash
# Temporary debug session
zsh -xv

# Or add to .zshrc
setopt XTRACE VERBOSE
```

## 🎨 Customization Examples

### Custom Prompt Themes

1. Download or create an Oh My Posh theme
2. Place it in `~/.config/zsh/themes/`
3. Update `08-prompt.zsh`:
```bash
eval "$(oh-my-posh init zsh --config ~/.config/zsh/themes/mytheme.json)"
```

### FZF Color Schemes

Add to `09-integrations.zsh`:
```bash
# Dracula theme
export FZF_DEFAULT_OPTS='--color=dark
--color=fg:-1,bg:-1,hl:#5fff87,fg+:-1,bg+:-1,hl+:#ffaf5f
--color=info:#af87ff,prompt:#5fff87,pointer:#ff87d7,marker:#ff87d7,spinner:#ff87d7'
```

### Custom Functions

Add to `04-functions.zsh`:
```bash
# Quick backup function
backup() {
    cp -r "$1" "$1.backup.$(date +%Y%m%d-%H%M%S)"
}

# Docker cleanup
docker-cleanup() {
    docker system prune -af
    docker volume prune -f
}
```

## 📦 Included Plugins

### Essential Plugins
- **zsh-syntax-highlighting**: Fish-like syntax highlighting
- **zsh-autosuggestions**: Fish-like autosuggestions
- **zsh-completions**: Additional completion definitions
- **fzf-tab**: FZF-powered tab completion

### OMZ Libraries & Plugins
- **git**: Git aliases and functions
- **sudo**: ESC ESC to prepend sudo
- **command-not-found**: Suggests packages for unknown commands
- **colored-man-pages**: Colorized man pages
- **extract**: Extract any archive with `extract`

## 🔧 Management Functions

The configuration includes built-in management functions with comprehensive help:

### Core Management
- **zsh-reload** - Reload configuration without restart
- **zsh-update [--all]** - Update Zinit, plugins, and system tools
- **zsh-clean** - Clear cache files for performance
- **zsh-test** - Validate configuration syntax
- **zsh-time [count]** - Measure startup performance
- **mdview <file>** - Smart markdown file viewer

### Backup & Restore System
- **zsh-backup [zsh|all|quick]** - Create smart backups
- **zsh-restore <backup-name>** - Safely restore configurations
- **zsh-backup-list** - Display backup inventory
- **zsh-backup-clean [N]** - Manage backup storage
- **zsh-backup-diff <backup>** - Compare configurations

### Git Integration
- **zsh-git <command>** - Git operations in config directory

### Getting Help
All functions support `--help` or `-h` for detailed usage:
```bash
zsh-backup --help      # Show backup options and examples
zsh-restore --help     # Learn about safe restore process
zsh-git --help         # View all git commands
```
- **web-search**: Search from terminal
- **jsontools**: JSON manipulation utilities

## 🔄 Updates

### Update Zinit and plugins:
```bash
# Using built-in function (recommended)
zsh-update        # Updates Zinit and all plugins
zsh-update --all  # Also updates Oh My Posh and system tools

# Or manually
zinit self-update
zinit update --all
zinit update plugin-name
```

### Update configuration:
```bash
# Using built-in git function (recommended)
zsh-git pull      # Pull latest changes
zsh-reload        # Reload configuration

# Or manually
cd ~/.config/zsh
git pull
source ~/.zshrc
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This configuration is released under the MIT License. See [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Zinit](https://github.com/zdharma-continuum/zinit) - Plugin manager
- [Oh My Zsh](https://ohmyz.sh/) - For the excellent plugins and libraries
- [Oh My Posh](https://ohmyposh.dev/) - Beautiful prompt themes
- [FZF](https://github.com/junegunn/fzf) - Fuzzy finder extraordinaire

## 📚 Resources

- [ZSH Documentation](https://zsh.sourceforge.io/Doc/)
- [Zinit Wiki](https://github.com/zdharma-continuum/zinit/wiki)
- [Oh My Posh Docs](https://ohmyposh.dev/docs)
- [Awesome ZSH Plugins](https://github.com/unixorn/awesome-zsh-plugins)

## 💡 Tips & Tricks

### Useful Shortcuts
- `Ctrl+R`: Fuzzy search command history
- `Ctrl+T`: Fuzzy file search
- `Alt+C`: Fuzzy directory change
- `ESC ESC`: Prepend sudo to command
- `Ctrl+L`: Clear screen
- `Ctrl+A/E`: Jump to beginning/end of line
- `Ctrl+W`: Delete word backward
- `Ctrl+K`: Delete from cursor to end of line

### Command Improvements
```bash
# Instead of 'cd'
cd          # Uses zoxide for smart jumping

# Instead of 'ls'
l           # eza with icons
ll          # eza long format
lt          # eza tree view

# Instead of 'cat'
bat file.txt        # Syntax highlighted output
mdview README.md    # Rendered markdown output

# Instead of 'find'
fd pattern  # Faster and easier

# Instead of 'grep'
rg pattern  # Ripgrep is blazing fast
```

---

**Happy Hacking! 🚀**

*If you encounter any issues or have suggestions, please open an issue on GitHub.*
