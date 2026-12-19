# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=5000
SAVEHIST=5000
setopt nomatch notify
unsetopt autocd beep
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/sudouser/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# --------------- Standards ---------------
export EDITOR=nvim
export VISUAL=nvim

# --------------- alias ---------------

## ----- cd -----
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'


## ----- ls -----
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'

## ----- git -----
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias glog='git log --oneline --graph --decorate'

## ----- editing qucik tools -----
alias grep='grep --color=auto'
alias v=nvim
alias df='df -h'
alias du='du -h'
alias free='free -h'

## ----- system -----
alias ports='ss -tulpn'
alias myip='curl -s ifconfig.me'

# --------------- Commands ---------------
# User added commands

## ----- mkdir -> cd -----
# make dir then cd into it
mcd() {
  mkdir -p -- "$1" && cd -- "$1"
}

## ----- extract archive -----
# extract almost any archive
extract() {
  case "$1" in
    *.tar.gz|*.tgz) tar xzf "$1" ;;
    *.tar.bz2)      tar xjf "$1" ;;
    *.tar.xz)       tar xJf "$1" ;;
    *.zip)          unzip "$1" ;;
    *.gz)           gunzip "$1" ;;
    *.7z)           7z x "$1" ;;
    *) echo "don't know how to extract '$1'" ;;
  esac
}

## ----- bakup file -----
# make a quick backup copy of file
bak() {
  for f in "$@"; do
    cp -r -- "$f" "$f.$(date +%s).bak"
  done
}

# --------------- Shortcuts ---------------
# User added commands

## ----- edit-command-line -----
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

