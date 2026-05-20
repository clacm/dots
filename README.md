# dotfiles

Personal macOS dev environment — nvim, tmux, zsh, starship — managed with [GNU Stow](https://www.gnu.org/software/stow/).

## What's inside

| package    | what it links into `~`                         |
|------------|-----------------------------------------------|
| `nvim/`    | `~/.config/nvim/` (lazy.nvim, catppuccin)     |
| `tmux/`    | `~/.tmux.conf` (TPM, catppuccin macchiato)    |
| `starship/`| `~/.config/starship.toml`                     |
| `zsh/`     | `~/.zshrc`, `~/.zprofile` (oh-my-zsh)         |

## Install on a fresh machine

```sh
git clone https://github.com/<you>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The script will:
1. Install Homebrew (if missing)
2. Install everything in `Brewfile` (stow, starship, neovim, tmux, eza, lazygit, MesloLGS Nerd Font, ...)
3. Install oh-my-zsh + `zsh-autosuggestions` + `zsh-syntax-highlighting`
4. Install TPM (tmux plugin manager) and the tmux plugins
5. Back up any pre-existing `~/.zshrc`, `~/.tmux.conf`, `~/.config/nvim` to `*.backup.<timestamp>`
6. `stow` everything into place

After install:
- Open a new shell
- In nvim run `:Lazy sync` to install plugins
- Set your terminal font to **MesloLGS Nerd Font** (otherwise icons render as boxes)

## Secrets

Anything machine-specific or secret goes in `~/.zshrc.local`, which is gitignored. `.zshrc` sources it automatically at the end. See `.zshrc.local.example`.

## Adding/changing configs

Edit files in `~/dotfiles/...` directly — stow links them, so changes are live. Commit and push when ready.

To add a new package: create a folder with the same structure relative to `$HOME`, then `stow <name>`.

## Removing

```sh
cd ~/dotfiles
stow -D zsh tmux nvim starship
```
