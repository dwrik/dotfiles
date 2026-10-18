###################
# command history #
###################

export HISTFILE="$XDG_DATA_HOME/.zsh_history"
export HISTSIZE=5000
export SAVEHIST=5000

setopt histignorespace   # ignore commands with preceding space
setopt appendhistory     # append to history file
setopt sharehistory      # import history from other sessions
setopt histignorealldups # remove duplicate entries from history

################
# misc options #
################

bindkey -v               # enable vim mode
unsetopt beep            # disable beep sound
setopt autocd            # cd into typed directory
setopt completealiases   # tab completion for aliases
stty stop undef          # disable ctrl-s to freeze terminal

#####################
# completion system #
#####################

# initialize
if type brew &>/dev/null; then
    fpath=(/opt/homebrew/share/zsh/{completions,site-functions} $fpath)
    autoload -Uz compinit
    compinit
fi

# enable for sudo commands
zstyle ':completion::complete:*' menu select gain-privileges 1

# include hidden files
_comp_options+=(globdots)

# ctrl + vim keys for navigating completion menu
zmodload zsh/complist
bindkey -M menuselect '^h' vi-backward-char
bindkey -M menuselect '^k' vi-up-line-or-history
bindkey -M menuselect '^l' vi-forward-char
bindkey -M menuselect '^j' vi-down-line-or-history
bindkey -v '^?' backward-delete-char

###########
# aliases #
###########

alias l="ls --color=auto"
alias ls="ls --color=auto"
alias la="ls -a --color=auto"
alias ll="ls -l --color=auto"
alias lla="ls -la --color=auto"
alias less="less --use-color"
alias grep="grep --color=auto"
alias diff="diff --color=auto"
alias vim="nvim"
alias vimdiff="nvim -d"
alias glog="git log --color --oneline | head -n 10"
alias gcom="git log --oneline --color --max-count=200 | fzf --ansi --no-sort --layout=reverse-list --multi --preview 'git show --color {+1}'"
alias weather="curl https://wttr.in/"

##############
# app config #
##############

# yazi cd on exit
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
        builtin cd -- "$cwd"
    fi
    rm -f -- "$tmp"
}

# add user scripts to path
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/maelstrom:$PATH"

# fzf shell integration options
export FZF_CTRL_T_COMMAND=
export FZF_CTRL_R_OPTS="--layout=reverse"
export FZF_ALT_C_OPTS="--walker-skip .git,.m2,.npm,.android,.cache,vim/plugged,venv,node_modules,target,Applications,Library,Photos\ Library.photoslibrary,Public,Postman,.Trash --preview 'tree -C {}'"
# enable fzf shell integration (ctrl-r, alt-c)
source <(fzf --zsh)
# option-c for alt-c binding
bindkey "ç" fzf-cd-widget
# run below command in vim to generate FZF colors from the
# current vim colorscheme and then add the generated line here
# :call append('$', printf('export FZF_DEFAULT_OPTS="%s"', matchstr(fzf#wrap().options, "--color[^']*")))
export FZF_DEFAULT_OPTS="--border=rounded --no-scrollbar --bind=ctrl-u:preview-half-page-up,ctrl-d:preview-half-page-down --color=16,border:#d8dbe4"
# command that fzf runs to filter files
export FZF_DEFAULT_COMMAND="rg --files --hidden --no-ignore -g '!{**/node_modules/**,**/.git/**,**/.DS_Store,**/.zsh_sessions/**,**/.config/alacritty/themes/**,**/.config/coc/**,**/vim/plugged/**,**/venv/**,**/.yarn/**,**/*.app/**,**/tomcat/**,**/thirdparty/**,.cpan,.nvm,.strap,.sdkman,.groovy,.cache,.local,.android,.cargo,.m2,.npm,.rustup,.vscode,go,Applications,Library,Public,Postman,Pictures,Music,Movies,Videos,.Trash}'"

############################################
# syntax highlighting (always keep at end) #
############################################

source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

######################
# p10k custom prompt #
######################

# to customize run `p10k configure` or edit ~/.p10k.zsh
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

##########
# sdkman #
##########

[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

##########
# iterm2 #
##########

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

