#!/bin/bash


ui_get_name() {
  local name
  read -r -e -p "Название аниме: " name || return 1
  printf '%s\n' "${name}"
}


ui_get_anime() {
  local -a titles=() ids=()
  local item title id choice

  for item in "$@"; do
    IFS=$'\t' read -r id title <<< "${item}"
    ids+=("${id}"); titles+=("${title}")
  done

  select choice in "${titles[@]}"; do
    if [[ -n "${choice}" ]]; then
      printf '%s\n' "${ids[REPLY-1]}"
      return 0
    fi
    printf '%s\n' "Неправильный номер" >&2
    return 1
  done
  
}


ui_get_episode() {
  local -a ordinals=() urls=()
  local item ordinal url choice

  for item in "$@"; do
    IFS=$'\t' read -r ordinal url <<< "${item}"
    ordinals+=("${ordinal}"); urls+=("${url}")
  done

  printf 'Доступны эпизоды %s-%s\n' "${ordinals[0]}" "${ordinals[-1]}" >&2
  read -r -p "Выберите номер: " choice
  for item in "${ordinals[@]}"; do
    if [[ "${item}" == "${choice}" ]]; then
      printf '%s\t%s\t%s\t%s' \
      "${urls[choice-1]}" "${choice}" "${ordinals[0]}" "${ordinals[-1]}"
      printf '\t%s' "${urls[@]}"
      printf '\n'
      return 0
    fi
  done
  printf '%s\n' "Неправильный номер" >&2
  return 1
}


ui_get_info() {
  local title rating year genres age episodes description

  IFS=$'\t' read -r title rating year genres age episodes description <<< "$1" || return 1

  printf '%s\nРейтинг: %s☆\nГод выпуска: %s\nЖанры: %s\nВозрастной рейтинг: %s\nКоличество серий: %s\n%s\n' \
  "${title}" "${rating}" "${year}" "${genres}" "${age}" "${episodes}" "${description}"
}


ui_anime_choice() {
  local choice

  select choice in "Информация об аниме" "Выбрать эпизод"; do
    case "${choice}" in
      "Информация об аниме")
        printf '%s\n' "${choice}"
        return
        ;;
      "Выбрать эпизод")
        printf '%s\n' "${choice}"
        return 
        ;;
      *)
        printf '%s\n' "Неправильный номер" >&2
        return 1
    esac
  done
}


ui_player_choice() {
  local ordinal=$1
  local first_ordinal=$2
  local last_ordinal=$3
  shift 3
  local urls=("$@")
  local choice

  
  select choice in "Слудующая серия" "Предыдущая серия" "Выход"; do
    case "${choice}" in
      "Слудующая серия")
        if (( ordinal == last_ordinal )); then
          printf '%s\n' "Текущая серия последняя" >&2
          continue
        fi
        printf '%s\t%s\n' "${urls[ordinal - first_ordinal + 1]}" "$((ordinal + 1))"
        return
        ;;
      "Предыдущая серия")
        if (( ordinal == first_ordinal )); then
          printf '%s\n' "Текущая серия первая" >&2
          continue
        fi
        printf '%s\t%s\n' "${urls[ordinal - first_ordinal - 1]}" "$((ordinal - 1))"
        return
        ;;
      "Выход")
        return
        ;;
      *)
        printf '%s\n' "Неправильный номер" >&2
        return 1
        ;;
    esac
  done
}