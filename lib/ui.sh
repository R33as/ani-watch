#!/bin/bash


ui_get_name() {
  local name
  read -r -e -p "Название аниме: " name || return 1
  printf '%s\n' "${name}"
}


ui_get_anime() {
  local PS3="Выберите номер: "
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
  local PS3="Выберите номер: "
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
      printf '%s\n' "${urls[choice-1]}"
      return 0
    fi
  done
  printf '%s\n' "Неправильный номер" >&2
  return 1
}