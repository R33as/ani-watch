#!/bin/bash


ui_get_name() {
  fzf --height=100% --reverse --info=hidden --prompt='Название аниме: ' \
      --bind 'enter:transform:[[ -n {q} ]] && echo print-query' < /dev/null 
}


ui_get_anime() {
  printf '%s\n' "$@" | fzf --delimiter='\t' --with-nth=2 --accept-nth=1 --prompt='Выберите аниме: ' \
                           --height=100% --reverse || return 1
}


ui_get_episode() {
  local line ordinal url first last

  IFS=$'\t' read -r first _ <<< "$1"
  IFS=$'\t' read -r last _ <<< "${@: -1}"

  line=$(printf '%s\n' "$@" | fzf --delimiter='\t' --with-nth=1 --prompt='Выберите эпизод: ' --height=100% \
                                  --reverse --info=hidden --header="${first}-${last}") || return 1

  IFS=$'\t' read -r ordinal url <<< "${line}"
  printf '%s\t%s\t%s\t%s' "${ordinal}" "${url}" "${first}" "${last}"
  printf '\t%s' "${@#*$'\t'}"
  printf '\n'
}


ui_get_info() {
  local title rating year genres age episodes description info

  IFS=$'\t' read -r title rating year genres age episodes description <<< "$1" || return 1

  printf -v info '%s\nРейтинг: %s☆\nГод выпуска: %s\nЖанры: %s\nВозрастной рейтинг: %s\nКоличество серий: %s\n%s\n' \
  "${title}" "${rating}" "${year}" "${genres}" "${age}" "${episodes}" "${description}"

  printf '%s\n' "$2" | fzf --no-input --reverse \
                           --header="$(fold -s -w "$(( $(tput cols) -4 ))" <<< "${info}")" 
}


ui_anime_choice() {
  printf '%s\n' "$@" | fzf --height=100% --reverse --no-input
}


ui_player_choice() {
  printf '%s\n' "$@" | fzf --height=100% --reverse --no-input
}