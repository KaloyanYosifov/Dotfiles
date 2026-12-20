# Name the herdr tab after the running command, like tmux automatic-rename.
[[ $HERDR_ENV == 1 && -n $HERDR_TAB_ID ]] || return 0

autoload -Uz add-zsh-hook

__herdr_tab_title() {
    [[ $1 == $__herdr_tab_title_last ]] && return
    __herdr_tab_title_last=$1
    herdr tab rename "$HERDR_TAB_ID" "$1" &> /dev/null
}

__herdr_tab_title_preexec() { __herdr_tab_title "${${(z)1}[1]}" }
__herdr_tab_title_precmd() { __herdr_tab_title "zsh" }

add-zsh-hook preexec __herdr_tab_title_preexec
add-zsh-hook precmd __herdr_tab_title_precmd
