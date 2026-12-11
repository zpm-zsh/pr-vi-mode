#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_VI_MODE_NORMAL_SYMBOL:='NORMAL'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_vi_mode=''

function _pr_vi_mode_update() {
  if [[ ${KEYMAP:-main} == vicmd ]]; then
    pr_vi_mode=" %{${c[yellow]}${c[bold]}%}${PR_VI_MODE_NORMAL_SYMBOL//\%/%%}%{${c[reset]}%}"
  else
    pr_vi_mode=''
  fi
}

function _pr_vi_mode_keymap_select() {
  _pr_vi_mode_update
  zle reset-prompt
}

function _pr_vi_mode_line_init() {
  pr_vi_mode=''
}

autoload -Uz add-zsh-hook add-zle-hook-widget
add-zsh-hook precmd _pr_vi_mode_line_init
add-zle-hook-widget zle-keymap-select _pr_vi_mode_keymap_select
add-zle-hook-widget zle-line-init _pr_vi_mode_line_init
