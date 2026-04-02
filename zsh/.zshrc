export ZSH="$HOME/.oh-my-zsh"
export EDITOR='nvim'

ZSH_THEME="flazz"
HIST_STAMPS="yyyy-mm-dd"
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 13

plugins=(git gitignore direnv)

source $ZSH/oh-my-zsh.sh

source $HOME/.env
