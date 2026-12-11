#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors

typeset -ga _resets=()
zle() { [[ $1 == reset-prompt ]] && _resets+=( reset ); return 0 }
load_plugin pr-vi-mode

KEYMAP=viins
_pr_vi_mode_keymap_select
assert_eq '' "$pr_vi_mode" 'hidden in the insert keymap'

KEYMAP=vicmd
_pr_vi_mode_keymap_select
assert_eq ' NORMAL' "$(plain "$pr_vi_mode")" 'NORMAL shown in vicmd with one leading space'
assert_eq 2 "$#_resets" 'prompt is reset on keymap change'

PR_VI_MODE_NORMAL_SYMBOL='N%'
_pr_vi_mode_keymap_select
assert_eq ' N%' "$(plain "$pr_vi_mode")" 'symbol set after load takes effect and a literal % is kept'
PR_VI_MODE_NORMAL_SYMBOL=NORMAL

_pr_vi_mode_line_init
assert_eq '' "$pr_vi_mode" 'reset to insert on line init'

KEYMAP=viins
_pr_vi_mode_keymap_select
assert_eq '' "$pr_vi_mode" 'hidden again after returning to insert'

harness_finish
