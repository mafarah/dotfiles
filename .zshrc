if [[ -n "$ZSH_DEBUGRC" ]]; then
  zmodload zsh/zprof
fi

source ~/.zplug/init.zsh
zplug "lukechilds/zsh-nvm"
zplug "zsh-users/zsh-history-substring-search"

if ! zplug check --verbose; then
  printf "Install zplug plugins? (y/N) "
  if read -q; then
    echo; zplug install
  fi
fi
zplug load

### nvm
export NVM_LAZY_LOAD=true
# source ~/.zsh-nvm/zsh-nvm.plugin.zsh

### Aliases
alias gpn='git push origin -u `git branch | grep "*" | cut -c 3-`'
alias gpp='git push personal -u `git branch | grep "*" | cut -c 3-`'
alias -s {cs,ts,html,json}=code
alias history='fc -il 1'
alias vim='nvim'
alias l='ls -lah'
alias ls='ls -G'

export EDITOR=nvim

### fzf
export FZF_DEFAULT_OPTS="--preview 'bat --color=always {}'"
export FZF_DEFAULT_COMMAND="fd --type f"
export FZF_CTRL_R_OPTS="
  --preview 'echo {}' --preview-window up:3:hidden:wrap
  --bind 'ctrl-/:toggle-preview'
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

### History substring completion
HISTORY_SUBSTRING_SEARCH_PREFIXED=true
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND=underline
HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=true
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down

### z (jumplist cd)
. ~/z.sh

### History config
HISTSIZE=999999999
SAVEHIST=$HISTSIZE

HISTORY_IGNORE="(ls|cd|pwd|exit)*"
HIST_STAMPS="yyyy-mm-dd"
setopt EXTENDED_HISTORY      # Write the history file in the ':start:elapsed;command' format.
setopt INC_APPEND_HISTORY    # Write to the history file immediately, not when the shell exits.
setopt SHARE_HISTORY         # Share history between all sessions.
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first when trimming history.
setopt HIST_IGNORE_DUPS      # Do not record an event that was just recorded again.
setopt HIST_IGNORE_SPACE     # Do not record an event starting with a space.
setopt HIST_FIND_NO_DUPS     # Do not display a line previously found.
setopt HIST_SAVE_NO_DUPS     # Do not write a duplicate event to the history file.
setopt HIST_VERIFY           # Do not execute immediately upon history expansion.
setopt APPEND_HISTORY        # append to history file (Default)
setopt HIST_NO_STORE         # Don't store history commands
setopt HIST_REDUCE_BLANKS    # Remove superfluous blanks from each command line being added to the history.

##### Flexport
export GITHUB_USERNAME=mfarah-fp

alias k="kubectl"

# alias dev="fx rdev"

# source ~/.devrc

if [[ -n "$ZSH_DEBUGRC" ]]; then
  zprof
fi

# Add RVM to PATH for scripting. Make sure this is the last PATH variable change.
export PATH="$PATH:$HOME/.rvm/bin"
alias mpr="/Users/mfarah/flexport/mpr"
alias fp="cd /Users/mfarah/flexport"
alias bastion='~/flexport/env-improvement/bin/bastion ssh'

# export NVM_DIR="$HOME/.nvm"
#  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && . "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
#  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
# This loads nvm bash_completion

source $HOME/.zsh_prompt

# Disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# function preexec () {
#   print -Pn "\e]0;🚀 $(print -rD $PWD) $1\a"
# }

# export PATH="/opt/homebrew/opt/mysql@8.4/bin:$PATH"
