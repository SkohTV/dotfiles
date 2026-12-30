# History of commands
export HISTCONTROL="ignoredups:erasedups"
export HISTSIZE=50000
export HISTFILESIZE=50000
shopt -s histappend

bind '"\e[A": history-substring-search-backward'
bind '"\e[B": history-substring-search-forward'
bind 'set show-all-if-ambiguous on'

export PROMPT_COMMAND="history -a; history -n; $PROMPT_COMMAND"
export EDITOR=nvim

# Load ssh agent
if [[ -z "$SSH_AUTH_SOCK" ]]; then
  eval "$(ssh-agent -s)" > /dev/null
fi


# Only for framework laptop
if [[ "$USER" == "skoh" ]]; then
  export NH_FLAKE=/home/skoh/dev/repo/dotfiles/nixos
  export PROMPT_COMMAND="zr; $PROMPT_COMMAND"
  alias z='sh $HOME/dev/scripts/zellij-init.sh'

  ssh-add ~/.ssh/nixos 2> /dev/null
  ssh-add ~/.ssh/aws.pem 2> /dev/null
  ssh-add ~/.ssh/new-aws.pem 2> /dev/null


# Only for thinkpad laptop
elif [[ "$USER" == "nixos" ]]; then
  export NH_FLAKE=/home/nixos/dotfiles/nixos

  ssh-add ~/.ssh/thinkpad 2> /dev/null
fi
  

# Aliases: simple
alias ll='eza -1abghlF --colour=always --group-directories-first --icons=always'
alias ls='eza -1bghlF --colour=always --group-directories-first --icons=always'
alias lt='eza -1bghlF --tree --colour=always --group-directories-first --icons=always'
alias cat='bat'
alias vim='nvim'
alias oc='opencode'
alias copy='wl-copy'

# Aliases: short
alias c='clear'
alias ssh='TERM=xterm-256color ssh'
alias py='python3'


# Aliases: functions
function nix() {
  NIX_SHELL_NAME="$1" command nix "$@"
}

function zr() {
  if [[ -n "$ZELLIJ" ]]; then
      NEW_CURRENT_WORKING_DIR_ZELLIJ="$(basename "$(git rev-parse --show-toplevel 2>/dev/null || echo -)")"
      if [[ "$CURRENT_WORKING_DIR_ZELLIJ" != "$NEW_CURRENT_WORKING_DIR_ZELLIJ" ]]; then
          CURRENT_WORKING_DIR_ZELLIJ="$NEW_CURRENT_WORKING_DIR_ZELLIJ"
          zellij action rename-tab "$CURRENT_WORKING_DIR_ZELLIJ"
      fi
  fi
}

# Promt & cd
eval "$(starship init bash)"
eval "$(zoxide init --cmd cd bash)"
