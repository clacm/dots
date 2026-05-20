# Q pre block. Keep at the top of this file.
#[[ -f "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh" ]] && builtin source "${HOME}/Library/Application Support/amazon-q/shell/zshrc.pre.zsh"

export CONFIG_PATH=config/local.yaml
#homebrew
export PKG_CONFIG_PATH="/opt/homebrew/opt/pixman/lib/pkgconfig"
#SpoofDPI
export PATH=$PATH:~/.spoof-dpi/bin
export PATH=$PATH:$(go env GOPATH)/bin
export PATH="$HOME/.local/bin:$PATH"
# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

#IfcConvert req
export LDFLAGS="-L/opt/homebrew/opt/zlib/lib"
export CPPFLAGS="-I/opt/homebrew/opt/zlib/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/zlib/lib/pkgconfig"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
#if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
#fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#ZSH_THEME="powerlevel10k/powerlevel10k"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.

plugins=(git zsh-autosuggestions zsh-syntax-highlighting web-search docker history)

source $ZSH/oh-my-zsh.sh

# User configuration

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
alias ls="eza --tree --level=1 --icons=always --no-time --no-user --no-permissions"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
#[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Q post block. Keep at the bottom of this file.
#source ~/powerlevel10k/powerlevel10k.zsh-theme
alias dc="docker compose"
alias lg="lazygit"
alias c="clear"
alias e="exit"
alias n="nvim"
alias t="TERM=xterm-256color tmux"
alias ga="(){git add $1}"
#alias gaf="git add frontend"
alias gs="git status"
alias gc="(){git commit -m $1}"
alias fuck="spoof-dpi"
alias fuckg="spoof-dpi google-chrome --proxy-server='http://127.0.0.1:8080'"
alias bs="yarn build && yarn start"
alias pd='pnpm dev'
eval "$(starship init zsh)"
fastfetch


# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section


# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Local, machine-specific overrides and secrets (not tracked in git)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
