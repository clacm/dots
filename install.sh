#!/usr/bin/env bash
# Bootstrap script for these dotfiles on a fresh macOS machine.
# Idempotent: safe to run multiple times.

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DOTFILES_DIR"

log() { printf "\033[1;34m==>\033[0m %s\n" "$*"; }

# 1. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  log "Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# 2. Brewfile packages
log "Installing Brewfile packages"
brew bundle --file="$DOTFILES_DIR/Brewfile"

# 3. oh-my-zsh (unattended, won't overwrite existing)
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  log "Installing oh-my-zsh"
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# 4. oh-my-zsh external plugins (referenced in .zshrc)
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  log "Installing zsh-autosuggestions"
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
  log "Installing zsh-syntax-highlighting"
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# 5. TPM (tmux plugin manager)
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  log "Installing TPM"
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# 6. Safety check: if ~/.zshrc already exists but ~/.zshrc.local doesn't,
#    the user probably has secrets / machine-specific settings in ~/.zshrc
#    that would stop working after we stow. Refuse and give instructions.
if [[ -f "$HOME/.zshrc" && ! -L "$HOME/.zshrc" && ! -f "$HOME/.zshrc.local" ]]; then
  cat <<EOF

  STOPPED: ${HOME}/.zshrc exists and looks like it was set up before this repo.
  It probably has machine-specific exports (API keys, work secrets, PATH tweaks)
  that won't be loaded after stow replaces it.

  Do this first:
    1. diff ${HOME}/.zshrc ${DOTFILES_DIR}/zsh/.zshrc
    2. Copy any export/alias lines that are unique to this machine into
       ${HOME}/.zshrc.local  (this file is gitignored and sourced by the
       repo .zshrc on every shell start).
    3. Re-run ./install.sh

  If you do not care about the current ${HOME}/.zshrc, just delete it (or
  move it aside) and re-run. The script always backs up anyway.

EOF
  exit 1
fi

# Move pre-existing dotfiles out of the way so stow can symlink
log "Backing up any conflicting files to *.backup"
for f in "$HOME/.zshrc" "$HOME/.zprofile" "$HOME/.tmux.conf"; do
  if [[ -f "$f" && ! -L "$f" ]]; then
    mv "$f" "$f.backup.$(date +%s)"
  fi
done
# nvim and starship live in ~/.config — stow will refuse if they exist as real dirs
for d in "$HOME/.config/nvim" "$HOME/.config/starship.toml"; do
  if [[ -e "$d" && ! -L "$d" ]]; then
    mv "$d" "$d.backup.$(date +%s)"
  fi
done
mkdir -p "$HOME/.config"

# 7. Stow packages
log "Stowing packages"
stow -v -t "$HOME" zsh tmux nvim starship

# 8. Reminder for local secrets
if [[ ! -f "$HOME/.zshrc.local" ]]; then
  log "Creating ~/.zshrc.local from example"
  cp "$DOTFILES_DIR/.zshrc.local.example" "$HOME/.zshrc.local"
  echo "    Edit ~/.zshrc.local to set your secrets/local overrides."
fi

# 9. Install tmux plugins (non-interactive)
if [[ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]]; then
  log "Installing tmux plugins"
  "$HOME/.tmux/plugins/tpm/bin/install_plugins" || true
fi

log "Done. Open a new shell. Inside nvim run :Lazy sync."
