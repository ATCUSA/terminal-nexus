#!/usr/bin/env bash

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}  ZSH Configuration Installer   ${NC}"
echo -e "${BLUE}================================${NC}"
echo ""

# Check if ZSH is installed
if ! command -v zsh &> /dev/null; then
    echo -e "${RED}Error: ZSH is not installed${NC}"
    echo -e "${YELLOW}Please install ZSH first:${NC}"
    echo "  Ubuntu/Debian: sudo apt install zsh"
    echo "  Fedora: sudo dnf install zsh"
    echo "  macOS: brew install zsh"
    exit 1
fi

# Create backup
if [[ -f "$HOME/.zshrc" ]] || [[ -d "$HOME/.config/zsh" ]]; then
    echo -e "${YELLOW}Creating backup of existing configuration...${NC}"
    BACKUP_BASE="$HOME/.local/share/zsh-backups"
    BACKUP_DIR="$BACKUP_BASE/install-backup-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$BACKUP_DIR"
    [[ -f "$HOME/.zshrc" ]] && cp "$HOME/.zshrc" "$BACKUP_DIR/"
    [[ -d "$HOME/.config/zsh" ]] && cp -r "$HOME/.config/zsh" "$BACKUP_DIR/"
    echo -e "${GREEN}Backup created at: $BACKUP_DIR${NC}"
fi

# Create directories
echo -e "${BLUE}Creating directory structure...${NC}"
mkdir -p "$HOME/.config/zsh"
mkdir -p "$HOME/.cache/zsh"
mkdir -p "$HOME/.local/state/zsh"
mkdir -p "$HOME/.zsh/completions"

# Copy files
echo -e "${BLUE}Copying configuration files...${NC}"
cp -r *.zsh "$HOME/.config/zsh/" 2>/dev/null || true
cp .zshrc "$HOME/" 2>/dev/null || true
cp .gitignore "$HOME/.config/zsh/" 2>/dev/null || true
cp README.md "$HOME/.config/zsh/" 2>/dev/null || true

# Install Zinit
if [[ ! -d "$HOME/.local/share/zinit/zinit.git" ]]; then
    echo -e "${BLUE}Installing Zinit plugin manager...${NC}"
    bash -c "$(curl --fail --show-error --silent --location https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"
fi

# Set ZSH as default shell
if [[ "$SHELL" != "$(which zsh)" ]]; then
    echo -e "${YELLOW}Would you like to set ZSH as your default shell? (y/N)${NC}"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        chsh -s "$(which zsh)"
        echo -e "${GREEN}Default shell changed to ZSH${NC}"
    fi
fi

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  Installation Complete! 🎉     ${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo -e "  1. Restart your terminal or run: ${BLUE}source \$HOME/.zshrc${NC}"
echo -e "  2. Plugins will auto-install on first run"
echo -e "  3. Customize \$HOME/.config/zsh/99-local.zsh for private settings"
echo ""
echo -e "${YELLOW}Optional: Install recommended tools:${NC}"
echo -e "  ${BLUE}eza${NC} - Better ls with icons"
echo -e "  ${BLUE}fzf${NC} - Fuzzy finder"
echo -e "  ${BLUE}oh-my-posh${NC} - Prompt theme engine"
echo -e "  ${BLUE}btop${NC} - Better system monitor"
echo ""