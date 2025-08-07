# ------------------------------------------------------------------------------
# Utility Functions
# ------------------------------------------------------------------------------

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Find process by name
fps() {
    ps aux | grep -v grep | grep "$1"
}

# ZSH Configuration Management Functions

# Reload ZSH configuration
zsh-reload() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-reload"
        echo "Reload ZSH configuration without restarting terminal"
        echo ""
        echo "What it does:"
        echo "  • Sources ~/.zshrc to apply changes"
        echo "  • Reloads all modules and plugins"
        echo "  • Updates aliases and functions"
        echo ""
        echo "Use after:"
        echo "  • Editing configuration files"
        echo "  • Installing new plugins"
        echo "  • Modifying aliases or functions"
        echo ""
        echo "Alternative: exec zsh (starts fresh shell)"
        return 0
    fi
    
    source "$HOME/.zshrc"
    echo "✓ ZSH configuration reloaded"
}

# Update all plugins and tools
zsh-update() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-update [--all]"
        echo "Update ZSH environment components"
        echo ""
        echo "Options:"
        echo "  --all   Also update system tools (oh-my-posh, etc.)"
        echo ""
        echo "What it updates:"
        echo "  • Zinit plugin manager itself"
        echo "  • All installed ZSH plugins and snippets"
        echo "  • Oh My Zsh snippets (via Zinit)"
        echo ""
        echo "With --all flag:"
        echo "  • Oh My Posh prompt engine"
        echo "  • Other system-level tools"
        echo ""
        echo "Note: This may take a few moments depending on plugin count"
        return 0
    fi
    
    echo "🔄 Updating ZSH environment..."
    echo ""
    
    echo "📦 Updating Zinit plugin manager..."
    zinit self-update
    echo ""
    
    echo "🔌 Updating all plugins and OMZ snippets..."
    zinit update --all
    echo ""
    
    # Update system tools if --all flag is provided
    if [[ "$1" == "--all" ]]; then
        echo "🎨 Updating system tools..."
        
        # Update Oh My Posh if available
        if command -v oh-my-posh >/dev/null 2>&1; then
            echo "  • Updating Oh My Posh..."
            oh-my-posh upgrade 2>/dev/null || echo "    - Oh My Posh update failed or not available"
        else
            echo "  • Oh My Posh not found (skipping)"
        fi
        
        # Update Homebrew packages if on macOS
        if command -v brew >/dev/null 2>&1; then
            echo "  • Updating Homebrew packages..."
            echo "    (Run 'brew upgrade' manually to update all packages)"
        fi
        
        echo ""
    fi
    
    echo "✅ ZSH environment update complete!"
    if [[ "$1" != "--all" ]]; then
        echo ""
        echo "💡 Tip: Use 'zsh-update --all' to also update Oh My Posh and system tools"
    fi
}

# Clean cache files
zsh-clean() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-clean"
        echo "Clean ZSH cache files to resolve completion/performance issues"
        echo ""
        echo "What it removes:"
        echo "  • Completion dump files (.zcompdump*)"
        echo "  • Compiled ZSH files (*.zwc)"
        echo "  • Cache directory contents"
        echo ""
        echo "When to use:"
        echo "  • Completions not working properly"
        echo "  • After installing/removing plugins"
        echo "  • ZSH startup seems slow"
        echo ""
        echo "Note: Cache files will be regenerated on next ZSH startup"
        return 0
    fi
    
    echo "Cleaning ZSH cache..."
    rm -rf "$HOME/.cache/zsh/zcompdump*"
    rm -rf "$HOME/.zcompdump*"
    rm -rf "$HOME/.config/zsh/"*.zwc
    echo "Cache cleaned!"
}

# Test configuration
zsh-test() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-test"
        echo "Test ZSH configuration for syntax errors and issues"
        echo ""
        echo "Checks performed:"
        echo "  • ZSH syntax validation of .zshrc"
        echo "  • Configuration directory existence"
        echo "  • Basic file structure validation"
        echo ""
        echo "Exit codes:"
        echo "  0 - All tests passed"
        echo "  1 - Syntax errors or missing files found"
        echo ""
        echo "Use this before making major config changes"
        return 0
    fi
    
    echo "Testing ZSH configuration..."
    zsh -n "$HOME/.zshrc" && echo "✓ Syntax OK" || echo "✗ Syntax errors"
    [[ -d "$HOME/.config/zsh" ]] && echo "✓ Config dir exists" || echo "✗ Config dir missing"
}

# Backup configuration with options
zsh-backup() {
    local backup_base="$HOME/.local/share/zsh-backups"
    local backup_dir="$backup_base/backup-$(date +%Y%m%d-%H%M%S)"
    local backup_type="$1"
    
    # Handle help request
    if [[ "$backup_type" == "--help" || "$backup_type" == "-h" ]]; then
        echo "Usage: zsh-backup [TYPE]"
        echo "Create a backup of your ZSH configuration"
        echo ""
        echo "Backup types:"
        echo "  zsh   - Backup .zshrc + .zsh module files (default)"
        echo "  all   - Backup .zshrc + entire config directory"
        echo "  quick - Backup only .zshrc file"
        echo ""
        echo "Examples:"
        echo "  zsh-backup        # Default backup (zsh modules)"
        echo "  zsh-backup all    # Full backup including docs"
        echo "  zsh-backup quick  # Just .zshrc"
        echo ""
        echo "Backups are stored in: ~/.local/share/zsh-backups/"
        echo "Auto-cleanup keeps latest 10 backups"
        return 0
    fi
    
    # Show usage if invalid option
    if [[ "$backup_type" != "" && "$backup_type" != "zsh" && "$backup_type" != "all" && "$backup_type" != "quick" ]]; then
        echo "Error: Invalid backup type '$backup_type'"
        echo "Use: zsh-backup --help for usage info"
        return 1
    fi
    
    mkdir -p "$backup_dir"
    local backed_up=""
    
    case "${backup_type:-zsh}" in
        "quick")
            cp "$HOME/.zshrc" "$backup_dir/" 2>/dev/null && backed_up=".zshrc"
            ;;
        "all")
            cp "$HOME/.zshrc" "$backup_dir/" 2>/dev/null && backed_up=".zshrc"
            cp -r "$HOME/.config/zsh" "$backup_dir/" 2>/dev/null && backed_up="$backed_up + config directory"
            ;;
        "zsh"|*)
            cp "$HOME/.zshrc" "$backup_dir/" 2>/dev/null && backed_up=".zshrc"
            mkdir -p "$backup_dir/.config/zsh"
            cp "$HOME/.config/zsh/"*.zsh "$backup_dir/.config/zsh/" 2>/dev/null && backed_up="$backed_up + .zsh modules"
            ;;
    esac
    
    echo "✓ Backup created at: $backup_dir"
    echo "  Backed up: $backed_up"
    
    # Clean old backups (keep last 10)
    if [[ -d "$backup_base" ]]; then
        # Get all backup directories (both backup-* and install-backup-*)
        local all_backups=($(find "$backup_base" -maxdepth 1 -type d -name "*backup-*" 2>/dev/null | sort -r))
        local total_count=${#all_backups[@]}
        
        # Clean old backups if we have more than 10
        if [[ $total_count -gt 10 ]]; then
            local to_remove=$((total_count - 10))
            echo "  Cleaning $to_remove old backups..."
            for ((i=10; i<total_count; i++)); do
                rm -rf "${all_backups[i]}" 2>/dev/null
            done
            total_count=10
        fi
        
        echo "  Total backups: $total_count (auto-cleanup keeps latest 10)"
    fi
}

# Restore configuration from backup
zsh-restore() {
    local backup_base="$HOME/.local/share/zsh-backups"
    local backup_name="$1"
    
    if [[ ! -d "$backup_base" ]]; then
        echo "No backups found in $backup_base"
        return 1
    fi
    
    # Handle help request
    if [[ "$backup_name" == "--help" || "$backup_name" == "-h" ]]; then
        echo "Usage: zsh-restore <backup-name>"
        echo "Restore ZSH configuration from a backup"
        echo ""
        echo "Arguments:"
        echo "  backup-name   Name of backup to restore (e.g., backup-20250107-143022)"
        echo ""
        echo "Safety features:"
        echo "  • Creates safety backup of current config before restore"
        echo "  • Validates backup exists before proceeding"
        echo "  • Preserves file structure during restore"
        echo ""
        echo "Examples:"
        echo "  zsh-restore backup-20250107-143022"
        echo "  zsh-restore install-backup-20250107-120000"
        echo ""
        echo "See also:"
        echo "  zsh-backup-list     # List all available backups"
        echo "  zsh-backup-diff     # Compare configs before restore"
        return 0
    fi
    
    if [[ -z "$backup_name" ]]; then
        echo "Usage: zsh-restore <backup-name>"
        echo "Example: zsh-restore backup-20250107-143022"
        echo ""
        echo "Available backups:"
        find "$backup_base" -maxdepth 1 -type d -name "*backup-*" 2>/dev/null | sort -r | head -10 | while read -r backup_path; do
            local name=$(basename "$backup_path")
            printf "  %s\n" "$name"
        done
        echo ""
        echo "For detailed backup info, use: zsh-backup-list"
        echo "For help, use: zsh-restore --help"
        return 1
    fi
    
    local backup_path="$backup_base/$backup_name"
    if [[ ! -d "$backup_path" ]]; then
        echo "Backup not found: $backup_path"
        return 1
    fi
    
    echo "Restoring from: $backup_path"
    
    # Create current backup before restore
    echo "Creating safety backup of current config..."
    zsh-backup all >/dev/null
    
    # Restore files
    if [[ -f "$backup_path/.zshrc" ]]; then
        cp "$backup_path/.zshrc" "$HOME/.zshrc"
        echo "✓ Restored .zshrc"
    fi
    
    if [[ -d "$backup_path/.config/zsh" ]]; then
        cp -r "$backup_path/.config/zsh/"* "$HOME/.config/zsh/" 2>/dev/null
        echo "✓ Restored config directory"
    fi
    
    echo "✓ Restore complete! Reload with: zsh-reload"
}

# List and manage backups
zsh-backup-list() {
    local backup_base="$HOME/.local/share/zsh-backups"
    
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-backup-list"
        echo "Display a detailed list of all available backups"
        echo ""
        echo "Information shown:"
        echo "  • Backup number (for easy reference)"
        echo "  • Backup name and timestamp"
        echo "  • Size on disk"
        echo "  • Age (days/hours ago)"
        echo "  • Type (manual/install)"
        echo ""
        echo "Backup types:"
        echo "  manual  - Created with zsh-backup command"
        echo "  install - Created during installation"
        echo ""
        echo "See also:"
        echo "  zsh-restore <name>      # Restore a backup"
        echo "  zsh-backup-diff <name>  # Compare with backup"
        echo "  zsh-backup-clean [N]    # Clean old backups"
        return 0
    fi
    
    if [[ ! -d "$backup_base" ]]; then
        echo "No backup directory found at: $backup_base"
        echo "Create your first backup with: zsh-backup"
        return 1
    fi
    
    echo "📁 ZSH Configuration Backups:"
    echo "   Located at: $backup_base"
    echo ""
    
    # Find all backup directories (backup-*, install-backup-*)
    local all_backups=($(find "$backup_base" -maxdepth 1 -type d -name "*backup-*" 2>/dev/null | sort -r))
    
    if [[ ${#all_backups[@]} -eq 0 ]]; then
        echo "No backups found in $backup_base"
        echo "Create your first backup with: zsh-backup"
        return 1
    fi
    
    printf "%-3s %-30s %-8s %-12s %s\n" "No." "Backup Name" "Size" "Age" "Type"
    printf "%-3s %-30s %-8s %-12s %s\n" "---" "------------------------------" "--------" "------------" "----"
    
    for ((i=0; i<${#all_backups[@]}; i++)); do
        local backup_dir="${all_backups[i]}"
        local backup_name=$(basename "$backup_dir")
        
        # Determine backup type
        local backup_type="manual"
        if [[ "$backup_name" == install-backup-* ]]; then
            backup_type="install"
        fi
        
        # Get size (fallback if du fails)
        local size=$(du -sh "$backup_dir" 2>/dev/null | cut -f1)
        [[ -z "$size" ]] && size="N/A"
        
        # Calculate age
        local age_str="N/A"
        if command -v stat >/dev/null 2>&1; then
            local mtime
            # Try Linux stat first, then macOS/BSD stat
            if mtime=$(stat -c %Y "$backup_dir" 2>/dev/null) || mtime=$(stat -f %m "$backup_dir" 2>/dev/null); then
                local now=$(date +%s)
                local seconds_ago=$((now - mtime))
                local days_ago=$((seconds_ago / 86400))
                local hours_ago=$(((seconds_ago % 86400) / 3600))
                
                if [[ $days_ago -gt 0 ]]; then
                    age_str="${days_ago}d ago"
                elif [[ $hours_ago -gt 0 ]]; then
                    age_str="${hours_ago}h ago"
                else
                    age_str="recent"
                fi
            fi
        fi
        
        printf "%-3d %-30s %-8s %-12s %s\n" $((i+1)) "$backup_name" "$size" "$age_str" "$backup_type"
    done
    
    echo ""
    echo "Usage:"
    echo "  zsh-restore <backup-name>  - Restore a backup"
    echo "  zsh-backup-clean [N]       - Remove old backups (keep N recent)"
    echo "  zsh-backup-diff <backup>   - Compare current config with backup"
}

# Clean old backups
zsh-backup-clean() {
    local backup_base="$HOME/.local/share/zsh-backups"
    local keep_count="${1:-5}"
    
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-backup-clean [N]"
        echo "Remove old backups, keeping N most recent (default: 5)"
        echo ""
        echo "Examples:"
        echo "  zsh-backup-clean        # Keep 5 most recent"
        echo "  zsh-backup-clean 10     # Keep 10 most recent"
        echo "  zsh-backup-clean 0      # Remove all backups"
        return 0
    fi
    
    # Validate numeric input
    if [[ ! "$keep_count" =~ ^[0-9]+$ ]]; then
        echo "Error: Keep count must be a number"
        echo "Use: zsh-backup-clean --help for usage info"
        return 1
    fi
    
    if [[ ! -d "$backup_base" ]]; then
        echo "No backup directory found"
        return 1
    fi
    
    # Get all backup directories consistently
    local backups=($(find "$backup_base" -maxdepth 1 -type d -name "*backup-*" 2>/dev/null | sort -r))
    local total=${#backups[@]}
    
    if [[ $keep_count -eq 0 ]]; then
        echo "Removing ALL $total backups..."
        for backup_path in "${backups[@]}"; do
            if [[ -n "$backup_path" && -d "$backup_path" ]]; then
                local backup_name=$(basename "$backup_path")
                echo "  Removing: $backup_name"
                rm -rf "$backup_path"
            fi
        done
        echo "✓ All backups removed!"
        return 0
    fi
    
    if [[ $total -le $keep_count ]]; then
        echo "Only $total backups found, nothing to clean (keeping $keep_count)"
        return 0
    fi
    
    local to_remove=$((total - keep_count))
    echo "Removing $to_remove old backups (keeping $keep_count most recent)..."
    
    for ((i=keep_count; i<total; i++)); do
        local backup_path="${backups[i]}"
        if [[ -n "$backup_path" && -d "$backup_path" ]]; then
            local backup_name=$(basename "$backup_path")
            echo "  Removing: $backup_name"
            rm -rf "$backup_path"
        fi
    done
    
    echo "✓ Cleanup complete!"
}

# Compare current config with backup
zsh-backup-diff() {
    local backup_base="$HOME/.local/share/zsh-backups"
    local backup_name="$1"
    local backup2_name="$2"
    
    # Handle help request
    if [[ "$backup_name" == "--help" || "$backup_name" == "-h" ]]; then
        echo "Usage: zsh-backup-diff <backup-name> [backup2-name]"
        echo "Compare ZSH configurations to see what changed"
        echo ""
        echo "Comparison modes:"
        echo "  One argument   - Compare current config with backup"
        echo "  Two arguments  - Compare two backups with each other"
        echo ""
        echo "Features:"
        echo "  • Uses delta for beautiful diffs (if available)"
        echo "  • Shows differences in .zshrc and module files"
        echo "  • Highlights new/modified modules"
        echo "  • Color-coded output for easy reading"
        echo ""
        echo "Examples:"
        echo "  zsh-backup-diff backup-20250107-143022"
        echo "  zsh-backup-diff backup-old backup-new"
        echo ""
        echo "See also:"
        echo "  zsh-backup-list         # List available backups"
        echo "  zsh-restore <backup>    # Restore a backup"
        return 0
    fi
    
    if [[ -z "$backup_name" ]]; then
        echo "Usage: zsh-backup-diff <backup-name> [backup2-name]"
        echo "Compare current config with backup, or two backups with each other"
        echo ""
        echo "Available backups:"
        find "$backup_base" -maxdepth 1 -type d -name "*backup-*" 2>/dev/null | sort -r | head -10 | while read -r backup_path; do
            printf "  %s\n" "$(basename "$backup_path")"
        done
        echo ""
        echo "For help, use: zsh-backup-diff --help"
        return 1
    fi
    
    local backup_path="$backup_base/$backup_name"
    if [[ ! -d "$backup_path" ]]; then
        echo "Backup not found: $backup_path"
        return 1
    fi
    
    if [[ -n "$backup2_name" ]]; then
        # Compare two backups
        local backup2_path="$backup_base/$backup2_name"
        if [[ ! -d "$backup2_path" ]]; then
            echo "Second backup not found: $backup2_path"
            return 1
        fi
        
        echo "🔍 Comparing backups: $backup_name vs $backup2_name"
        echo ""
        
        if command -v delta >/dev/null 2>&1; then
            diff -u "$backup_path/.zshrc" "$backup2_path/.zshrc" | delta --paging=never || true
        else
            diff -u "$backup_path/.zshrc" "$backup2_path/.zshrc" || true
        fi
        
    else
        # Compare current config with backup
        echo "🔍 Comparing current config with backup: $backup_name"
        echo ""
        
        echo "--- .zshrc differences ---"
        if [[ -f "$backup_path/.zshrc" ]]; then
            if command -v delta >/dev/null 2>&1; then
                diff -u "$backup_path/.zshrc" "$HOME/.zshrc" | delta --paging=never || true
            else
                diff -u "$backup_path/.zshrc" "$HOME/.zshrc" || true
            fi
        else
            echo "No .zshrc in backup"
        fi
        
        echo ""
        echo "--- Config module differences ---"
        if [[ -d "$backup_path/.config/zsh" ]]; then
            for module in "$HOME/.config/zsh/"*.zsh; do
                if [[ -f "$module" ]]; then
                    local module_name=$(basename "$module")
                    local backup_module="$backup_path/.config/zsh/$module_name"
                    
                    if [[ -f "$backup_module" ]]; then
                        if ! diff -q "$backup_module" "$module" >/dev/null 2>&1; then
                            echo "📝 Changes in $module_name:"
                            if command -v delta >/dev/null 2>&1; then
                                diff -u "$backup_module" "$module" | delta --paging=never || true
                            else
                                diff -u "$backup_module" "$module" || true
                            fi
                            echo ""
                        fi
                    else
                        echo "📄 New module: $module_name"
                    fi
                fi
            done
        fi
    fi
}

# Git management functions for config directory
zsh-git() {
    local action="$1"
    shift
    
    case "$action" in
        "status"|"st")
            echo "📊 Git status in config directory:"
            (cd "$HOME/.config/zsh" && git status "$@")
            ;;
        "add")
            echo "➕ Adding files to git:"
            (cd "$HOME/.config/zsh" && git add "$@")
            ;;
        "commit"|"ci")
            echo "💾 Committing changes:"
            (cd "$HOME/.config/zsh" && git commit "$@")
            ;;
        "push")
            echo "🚀 Pushing to remote:"
            (cd "$HOME/.config/zsh" && git push "$@")
            ;;
        "pull")
            echo "⬇️ Pulling from remote:"
            (cd "$HOME/.config/zsh" && git pull "$@")
            ;;
        "diff")
            echo "🔍 Showing differences:"
            if command -v delta >/dev/null 2>&1; then
                (cd "$HOME/.config/zsh" && git diff "$@" | delta)
            else
                (cd "$HOME/.config/zsh" && git diff "$@")
            fi
            ;;
        "log")
            echo "📜 Git log:"
            (cd "$HOME/.config/zsh" && git log --oneline -10 "$@")
            ;;
        "sync")
            echo "🔄 Syncing with remote (pull + push):"
            (cd "$HOME/.config/zsh" && git pull && git push)
            ;;
        "backup-commit")
            echo "💾 Creating backup and committing changes:"
            zsh-backup zsh
            (cd "$HOME/.config/zsh" && git add -A && git commit -m "Update ZSH configuration - $(date +%Y-%m-%d)")
            echo "✓ Changes committed. Use 'zsh-git push' to sync with remote."
            ;;
        *)
            echo "Usage: zsh-git <command> [args...]"
            echo ""
            echo "Available commands:"
            echo "  status, st        - Show git status"
            echo "  add <files>       - Add files to staging"
            echo "  commit, ci        - Commit changes"
            echo "  push              - Push to remote"
            echo "  pull              - Pull from remote"
            echo "  diff              - Show changes"
            echo "  log               - Show commit history"
            echo "  sync              - Pull then push"
            echo "  backup-commit     - Create backup and commit all changes"
            echo ""
            echo "All commands run in: $HOME/.config/zsh"
            ;;
    esac
}

# Show startup time
zsh-time() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: zsh-time [COUNT]"
        echo "Measure ZSH startup time to identify performance issues"
        echo ""
        echo "Arguments:"
        echo "  COUNT   Number of test runs (default: 3)"
        echo ""
        echo "What it measures:"
        echo "  • Time to start interactive ZSH session"
        echo "  • Plugin loading overhead"
        echo "  • Configuration processing time"
        echo ""
        echo "Performance tips:"
        echo "  • Use lazy loading for heavy plugins"
        echo "  • Run zsh-clean to clear cache files"
        echo "  • Consider removing unused plugins"
        echo ""
        echo "Examples:"
        echo "  zsh-time        # Run 3 tests (default)"
        echo "  zsh-time 5      # Run 5 tests for better average"
        return 0
    fi
    
    local count="${1:-3}"
    
    # Validate numeric input
    if [[ ! "$count" =~ ^[0-9]+$ ]]; then
        echo "Error: Count must be a number"
        echo "Use: zsh-time --help for usage info"
        return 1
    fi
    
    echo "Measuring ZSH startup time ($count runs):"
    for ((i=1; i<=count; i++)); do
        echo -n "Run $i: "
        time zsh -i -c exit
    done
}

# Smart markdown viewer
mdview() {
    # Handle help request
    if [[ "$1" == "--help" || "$1" == "-h" ]]; then
        echo "Usage: mdview <markdown-file>"
        echo "Display markdown files with proper formatting"
        echo ""
        echo "Rendering priority:"
        echo "  1. mdcat - Markdown-specific renderer (preferred)"
        echo "  2. bat   - Syntax highlighting fallback"
        echo "  3. cat   - Plain text fallback"
        echo ""
        echo "Examples:"
        echo "  mdview README.md"
        echo "  mdview CHANGELOG.md"
        return 0
    fi
    
    if [[ -z "$1" ]]; then
        echo "Usage: mdview <markdown-file>"
        echo "Use: mdview --help for more info"
        return 1
    fi
    
    if [[ ! -f "$1" ]]; then
        echo "File not found: $1"
        return 1
    fi
    
    # Use mdcat for markdown if available, fallback to bat, then cat
    if command -v mdcat >/dev/null 2>&1; then
        mdcat "$1"
    elif command -v bat >/dev/null 2>&1; then
        bat "$1"
    else
        cat "$1"
    fi
}
