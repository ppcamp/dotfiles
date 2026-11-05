# vim: ts=2 sts=2 sw=2 et:

# Ctrl+A
# Ctrl+E
# Ctrl+W
# Ctrl+Backspace to kill word

# zle -L # to list all registered zsh widgets
# bindkey -M vicmd v edit-command-line

# Zsh-autossugestions
bindkey '^y' autosuggest-accept # accept word suggestion
# Ctrl+Space accepts the suggestion chunk by chunk, like nvim's `w`: only
# letters, digits and `_` are word chars, so `export FOO=bar` is accepted as
# `export `, `FOO=`, `bar` and `/usr/local` as `/usr/`, `local`.
accept-suggestion-chunk() {
  local WORDCHARS='_'
  zle .forward-word
}
zle -N accept-suggestion-chunk
ZSH_AUTOSUGGEST_PARTIAL_ACCEPT_WIDGETS+=(accept-suggestion-chunk)
bindkey '^ ' accept-suggestion-chunk

# Ctrl+Right accepts the suggestion up to the next space; without a
# suggestion it behaves as the default forward-word.
accept-suggestion-to-space() {
  if [[ -n $POSTDISPLAY ]]; then
    local rest=${BUFFER[CURSOR+1,-1]}
    CURSOR+=${#${(M)rest##[[:space:]]#[^[:space:]]#}}
  else
    zle .forward-word
  fi
}
zle -N accept-suggestion-to-space
ZSH_AUTOSUGGEST_PARTIAL_ACCEPT_WIDGETS+=(accept-suggestion-to-space)

# Ctrl+Enter (kitty sends CSI 13;5u, see kitty.conf) accepts the whole suggestion
bindkey '^[[13;5u' autosuggest-accept
# Move forward/backward by a word
bindkey '^[[1;5C' accept-suggestion-to-space # Ctrl + Right
bindkey '^[[1;5D' backward-word # Ctrl + Left

bindkey '^H' backward-kill-word # ctrl+backspace to kill word
bindkey '^[[3;5~' kill-word     # ctrl+delete to kill word

copy-lbuffer() {
  echo -n "$LBUFFER" | xcp && LBUFFER=''
}
zle -N copy-lbuffer copy-lbuffer # register widget to copy
bindkey '^[w' copy-lbuffer       # alt+w copy

bindkey '^I' menu-complete           # TAB/Ctrl+i cycles forward
bindkey '^[[Z' reverse-menu-complete # Shift+TAB cycles backward

# bindkey # Shows the key bindings
# Ctrl+x ctrl+v # opens the vi mode

# Edit command line in a new $EDITOR when hitting ctrl+x ctrl+e
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
