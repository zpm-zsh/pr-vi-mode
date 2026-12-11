# Plugin for ZSH who displays the vi keymap

Plugin creates a global variable `pr_vi_mode` that shows a marker while the vi normal (`vicmd`) keymap is active and is empty in insert mode. It hooks `zle-keymap-select` and `zle-line-init` with `add-zle-hook-widget`, so widgets you defined yourself are kept.

### Example

```sh
PROMPT='$pr_vi_mode ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every keymap change.

| Variable | Default | Description |
|---|---|---|
| `PR_VI_MODE_NORMAL_SYMBOL` | `NORMAL` | Text shown in the normal keymap |

## Installation

### This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors)

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin.
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-vi-mode
```
* After that, add `pr-vi-mode` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-vi-mode` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-vi-mode` into your `.zshrc`
