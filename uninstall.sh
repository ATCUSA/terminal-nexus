#!/usr/bin/env bash

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${RED}================================${NC}"
echo -e "${RED}  ZSH Configuration Uninstaller ${NC}"
echo -e "${RED}================================${NC}"
echo ""

echo -e "${YELLOW}This will remove the modular ZSH configuration.${NC}"
echo -e "${YELLOW}Your backup (if any) will be preserved.${NC}"
echo ""
read -p "Are you sure you want to continue? (y/N) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${GREEN}Uninstallation cancelled${NC}"
    exit 0
fi

echo -e "${YELLOW}Removing configuration files...${NC}"

# Remove main .zshrc if it's ours
if grep -q "ZSH Configuration - Main Entry Point" "$HOME/.zshrc" 2>/dev/null; then
    rm -f "$HOME/.zshrc"
    echo -e "${GREEN}✓ Removed \$HOME/.zshrc${NC}"
fi

# Remove config directory
if [[ -d "$HOME/.config/zsh" ]]; then
    rm -rf "$HOME/.config/zsh"
    echo -e "${GREEN}✓ Removed \$HOME/.config/zsh${NC}"
fi

# Optional: Remove Zinit
echo ""
echo -e "${YELLOW}Do you want to remove Zinit plugin manager? (y/N)${NC}"
read -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf "$HOME/.local/share/zinit"
    echo -e "${GREEN}✓ Removed Zinit${NC}"
fi

# Optional: Clear cache
echo -e "${YELLOW}Do you want to clear ZSH cache? (y/N)${NC}"
read -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -rf "$HOME/.cache/zsh"
    rm -rf "$HOME/.local/state/zsh"
    echo -e "${GREEN}✓ Cleared cache${NC}"
fi

echo ""
echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  Uninstallation Complete       ${NC}"
echo -e "${GREEN}================================${NC}"
echo ""

# Look for backups
BACKUP_BASE="$HOME/.local/share/zsh-backups"
if [[ -d "$BACKUP_BASE" ]]; then
    BACKUPS=$(ls -dt "$BACKUP_BASE"/* 2>/dev/null | head -5)
    if [[ -n "$BACKUPS" ]]; then
        echo -e "${YELLOW}Found backup(s) in $BACKUP_BASE:${NC}"
        echo "$BACKUPS"
        echo ""
        echo -e "${YELLOW}To restore a backup:${NC}"
        echo -e "  cp \$HOME/.local/share/zsh-backups/backup-TIMESTAMP/.zshrc \$HOME/"
        echo -e "  cp -r \$HOME/.local/share/zsh-backups/backup-TIMESTAMP/.config/zsh \$HOME/.config/"
    fi
fi

echo -e "${YELLOW}Remember to restart your shell or switch back to your previous shell${NC}"