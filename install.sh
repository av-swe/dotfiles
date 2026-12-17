#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

log() { printf "\033[1;34m==>\033[0m %s\n" "$1"; }

link_file() {
  local src="$1"
  local dest="$2"

  # Ensure parent directory exists
  mkdir -p "$(dirname "$dest")"

  # If destination already points to the right place, skip
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    log "Already linked: $dest"
    return
  fi

  # Backup existing real file or directory
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$BACKUP_DIR"
    log "Backing up existing $dest -> $BACKUP_DIR/"
    mv "$dest" "$BACKUP_DIR/"
  fi

  ln -s "$src" "$dest"
  log "Linked $dest -> $src"
}

# 1. Install Homebrew packages if Brewfile exists and brew is installed
if command -v brew >/dev/null 2>&1 && [ -f "$DOTFILES_DIR/Brewfile" ]; then
  log "Installing Homebrew packages from Brewfile..."
  brew bundle --file="$DOTFILES_DIR/Brewfile"
fi

# 2. Install Oh My Zsh if not already present
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  log "Installing Oh My Zsh..."
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://githubusercontent.com)"
fi

# 3. Create symlinks
log "Creating symlinks..."
link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# Link any custom Oh My Zsh files
if [ -d "$DOTFILES_DIR/zsh/custom" ]; then
  for file in "$DOTFILES_DIR"/zsh/custom/*.zsh; do
    [ -e "$file" ] || continue
    link_file "$file" "$HOME/.oh-my-zsh/custom/$(basename "$file")"
  done
fi

# 4. Point iTerm2 to the dotfiles folder automatically (macOS only)
if [[ "$OSTYPE" == "darwin"* ]] && [ -d "$DOTFILES_DIR/iterm2" ]; then
  log "Configuring iTerm2 to load preferences from $DOTFILES_DIR/iterm2..."
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES_DIR/iterm2"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
fi

log "Done! Restart your terminal or run: source ~/.zshrc"
