# ============================================================================
# Makefile for ZSH Configuration Management
# ============================================================================
# Usage: make [target]
# Run 'make help' to see all available commands

.PHONY: help install uninstall backup update clean test lint

# Colors for output
RED := \033[0;31m
GREEN := \033[0;32m
YELLOW := \033[1;33m
BLUE := \033[0;34m
NC := \033[0m # No Color

# Directories
CONFIG_DIR := $(HOME)/.config/zsh
CACHE_DIR := $(HOME)/.cache/zsh
STATE_DIR := $(HOME)/.local/state/zsh
BACKUP_DIR := $(HOME)/.zsh-backup-$(shell date +%Y%m%d-%H%M%S)

help: ## Show this help message
	@echo "$(BLUE)ZSH Configuration Makefile$(NC)"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(GREEN)%-15s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "Examples:"
	@echo "  make install    # Install the configuration"
	@echo "  make update     # Update all plugins"
	@echo "  make clean      # Clean cache files"

install: backup ## Install the ZSH configuration
	@echo "$(GREEN)Installing ZSH configuration...$(NC)"
	@mkdir -p $(CONFIG_DIR) $(CACHE_DIR) $(STATE_DIR) $(HOME)/.zsh/completions
	@cp -r *.zsh $(CONFIG_DIR)/ 2>/dev/null || echo "$(YELLOW)No .zsh files to copy$(NC)"
	@[ -f .zshrc ] && cp .zshrc $(HOME)/.zshrc || echo "$(YELLOW).zshrc not found$(NC)"
	@echo "$(GREEN)Installation complete!$(NC)"
	@echo "$(YELLOW)Please restart your shell or run: source ~/.zshrc$(NC)"

uninstall: ## Uninstall the ZSH configuration
	@echo "$(RED)Uninstalling ZSH configuration...$(NC)"
	@echo "$(YELLOW)This will remove your current ZSH configuration.$(NC)"
	@read -p "Are you sure? (y/N) " -n 1 -r; \
	echo ""; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		rm -f $(HOME)/.zshrc; \
		rm -rf $(CONFIG_DIR); \
		echo "$(GREEN)Uninstallation complete!$(NC)"; \
	else \
		echo "$(YELLOW)Uninstallation cancelled$(NC)"; \
	fi

backup: ## Backup current configuration
	@echo "$(YELLOW)Creating backup...$(NC)"
	@if [ -f $(HOME)/.zshrc ] || [ -d $(CONFIG_DIR) ]; then \
		mkdir -p $(BACKUP_DIR); \
		[ -f $(HOME)/.zshrc ] && cp $(HOME)/.zshrc $(BACKUP_DIR)/ || true; \
		[ -d $(CONFIG_DIR) ] && cp -r $(CONFIG_DIR) $(BACKUP_DIR)/ || true; \
		echo "$(GREEN)Backup created at: $(BACKUP_DIR)$(NC)"; \
	else \
		echo "$(YELLOW)No existing configuration to backup$(NC)"; \
	fi

update: ## Update Zinit and all plugins
	@echo "$(GREEN)Updating Zinit and plugins...$(NC)"
	@if command -v zsh >/dev/null 2>&1; then \
		zsh -i -c "zinit self-update && zinit update --all && exit" 2>/dev/null || \
		echo "$(YELLOW)Please run this after installation or check if Zinit is installed$(NC)"; \
	else \
		echo "$(RED)ZSH is not installed$(NC)"; \
	fi

clean: ## Clean cache and temporary files
	@echo "$(YELLOW)Cleaning cache files...$(NC)"
	@rm -rf $(CACHE_DIR)/zcompdump* 2>/dev/null || true
	@rm -rf $(HOME)/.zcompdump* 2>/dev/null || true
	@rm -rf $(CONFIG_DIR)/*.zwc 2>/dev/null || true
	@rm -rf $(HOME)/.zsh_history.lock 2>/dev/null || true
	@echo "$(GREEN)Cache cleaned!$(NC)"

test: ## Test the configuration
	@echo "$(YELLOW)Testing ZSH configuration...$(NC)"
	@echo ""
	@echo "$(BLUE)Checking ZSH installation...$(NC)"
	@if command -v zsh >/dev/null 2>&1; then \
		echo "$(GREEN)✓ ZSH is installed: $$(zsh --version)$(NC)"; \
	else \
		echo "$(RED)✗ ZSH is not installed$(NC)"; \
	fi
	@echo ""
	@echo "$(BLUE)Checking configuration syntax...$(NC)"
	@if [ -f $(HOME)/.zshrc ]; then \
		zsh -n $(HOME)/.zshrc 2>/dev/null && \
		echo "$(GREEN)✓ .zshrc syntax is valid$(NC)" || \
		echo "$(RED)✗ .zshrc has syntax errors$(NC)"; \
	else \
		echo "$(RED)✗ .zshrc not found$(NC)"; \
	fi
	@echo ""
	@echo "$(BLUE)Checking required directories...$(NC)"
	@[ -d $(CONFIG_DIR) ] && echo "$(GREEN)✓ Config directory exists$(NC)" || echo "$(RED)✗ Config directory missing$(NC)"
	@[ -d $(CACHE_DIR) ] && echo "$(GREEN)✓ Cache directory exists$(NC)" || echo "$(RED)✗ Cache directory missing$(NC)"
	@[ -d $(STATE_DIR) ] && echo "$(GREEN)✓ State directory exists$(NC)" || echo "$(RED)✗ State directory missing$(NC)"
	@echo ""
	@echo "$(BLUE)Checking Zinit installation...$(NC)"
	@[ -d $(HOME)/.local/share/zinit/zinit.git ] && \
		echo "$(GREEN)✓ Zinit is installed$(NC)" || \
		echo "$(YELLOW)✗ Zinit not installed (will auto-install on first run)$(NC)"

lint: ## Lint shell scripts (requires shellcheck)
	@echo "$(YELLOW)Linting shell scripts...$(NC)"
	@if command -v shellcheck >/dev/null 2>&1; then \
		for file in $(CONFIG_DIR)/*.zsh $(HOME)/.zshrc; do \
			[ -f "$$file" ] && echo "Checking $$file..." && shellcheck -s bash "$$file" || true; \
		done; \
		echo "$(GREEN)Linting complete!$(NC)"; \
	else \
		echo "$(YELLOW)shellcheck not installed.$(NC)"; \
		echo "Install it with:"; \
		echo "  Ubuntu/Debian: sudo apt install shellcheck"; \
		echo "  macOS: brew install shellcheck"; \
		echo "  Arch: sudo pacman -S shellcheck"; \
	fi

info: ## Show configuration information
	@echo "$(BLUE)ZSH Configuration Information$(NC)"
	@echo ""
	@echo "$(GREEN)Directories:$(NC)"
	@echo "  Config: $(CONFIG_DIR)"
	@echo "  Cache:  $(CACHE_DIR)"
	@echo "  State:  $(STATE_DIR)"
	@echo ""
	@echo "$(GREEN)Files:$(NC)"
	@ls -la $(CONFIG_DIR) 2>/dev/null || echo "  $(YELLOW)Config directory not found$(NC)"
	@echo ""
	@echo "$(GREEN)Current Shell:$(NC)"
	@echo "  $$SHELL"
	@echo ""
	@if command -v zsh >/dev/null 2>&1; then \
		echo "$(GREEN)ZSH Version:$(NC)"; \
		zsh --version; \
	fi

reset: ## Reset configuration to defaults (destructive!)
	@echo "$(RED)WARNING: This will completely reset your ZSH configuration!$(NC)"
	@echo "$(YELLOW)All customizations will be lost!$(NC)"
	@read -p "Type 'RESET' to confirm: " confirm; \
	if [ "$$confirm" = "RESET" ]; then \
		$(MAKE) backup; \
		rm -rf $(CONFIG_DIR); \
		rm -f $(HOME)/.zshrc; \
		rm -rf $(CACHE_DIR); \
		rm -rf $(STATE_DIR); \
		rm -rf $(HOME)/.local/share/zinit; \
		echo "$(GREEN)Configuration reset complete!$(NC)"; \
		echo "$(YELLOW)Run 'make install' to reinstall$(NC)"; \
	else \
		echo "$(YELLOW)Reset cancelled$(NC)"; \
	fi

# Special targets for development
dev-reload: ## Reload ZSH configuration (for development)
	@echo "$(YELLOW)Reloading configuration...$(NC)"
	@zsh -i -c "source ~/.zshrc && echo 'Configuration reloaded'" || \
		echo "$(RED)Failed to reload configuration$(NC)"

dev-time: ## Measure ZSH startup time
	@echo "$(BLUE)Measuring ZSH startup time...$(NC)"
	@echo ""
	@for i in 1 2 3; do \
		echo "Run $$i:"; \
		time zsh -i -c exit; \
		echo ""; \
	done

dev-profile: ## Profile ZSH startup (detailed)
	@echo "$(BLUE)Profiling ZSH startup...$(NC)"
	@echo "$(YELLOW)This will create a detailed log file$(NC)"
	@zsh -xv 2>&1 | head -1000 > zsh-profile.log
	@echo "$(GREEN)Profile saved to zsh-profile.log$(NC)"
	@echo "View with: less zsh-profile.log"
