# Minimal Tokyo Night prompt: short path, git branch, vi-mode-aware prompt char.
# Colors are terminal ANSI names; the Konsole TokyoNight palette maps them.

_tokyo_git() {
  local b=$(git_current_branch)
  [[ -z $b ]] && return
  local dirty
  [[ -n $(git status --porcelain --ignore-submodules=dirty 2>/dev/null | head -1) ]] && dirty="%F{yellow}*%f"
  echo " %F{magenta}${b//\%/%%}%f$dirty"
}

_tokyo_char='❯'
_tokyo_keymap() {
  [[ $KEYMAP == vicmd ]] && _tokyo_char='❮' || _tokyo_char='❯'
  zle reset-prompt
}
zle -N zle-keymap-select _tokyo_keymap
zle -N zle-line-init _tokyo_keymap

PROMPT='%F{blue}%2~%f$(_tokyo_git) %(?.%F{magenta}.%F{red})${_tokyo_char}%f '
RPROMPT=''
