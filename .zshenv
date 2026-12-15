# sourced on every invocation of zsh
# https://github.com/doronbehar/dotfiles/blob/master/.zshenv

# Don't source any global config files from `/etc`.
unsetopt GLOBAL_RCS

# https://wiki.zshell.dev/docs/guides/customization#disabling-system-wide-compinit-call-ubuntu
if [[ ${OSTYPE} == linux* ]] && [[ -e /etc/debian_version ]]; then
  # Disable keyboard changes and compinit in /etc/zsh/zshrc.
  # zi takes care of this.
  DEBIAN_PREVENT_KEYBOARD_CHANGES=1
  skip_global_compinit=1
fi

# enable 256 color
if [ -n "$TMUX" ]; then
    export TERM="tmux-256color"
  else
    export TERM="xterm-256color"
fi

# https://zameermanji.com/blog/2012/12/30/using-vim-as-manpager/
export EDITOR="vim"
export MANPAGER="vim +MANPAGER -R --not-a-term -"
export MANWIDTH="999"
export VISUAL="$EDITOR"
export BLOCKSIZE="K" # show blocks as kilobytes
unset MAILCHECK # don't check for mails

export HISTORY_IGNORE="([bf]g|clear|exit|history|incognito|l|l[adfls]|pwd|x|\#*)"
export ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)
# https://github.com/hlissner/dotfiles/blob/254aea2230e1350409a7ae7b6566bcd98f5b5360/config/zsh/completion.zsh#L1
# ignore ones with a length greater than 80 -- thanks to https://github.com/Aloxaf
export ZSH_AUTOSUGGEST_HISTORY_IGNORE='?(#c80,)'
# https://github.com/zsh-users/zsh-autosuggestions
export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20 # recommended
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=242"
export ZSH_AUTOSUGGEST_STRATEGY=match_prev_cmd  # Match on previous history command also
export ZSH_AUTOSUGGEST_USE_ASYNC=1

# pip
export PATH=$PATH:$HOME/.local/bin
# https://pydevtools.com/handbook/how-to/how-to-require-a-virtual-for-installing-packages/
export PIP_REQUIRE_VIRTUALENV=true
export PYTHONIOENCODING='UTF-8'

# Treat these characters as part of a word.
[[ -n "$WORDCHARS" ]] || export WORDCHARS='*?_-.[]~&;!#$%^(){}<>'

# CMake and Make
# https://github.com/rizsotto/Bear Generate compile_commands.json for any C or C++ build
export CMAKE_EXPORT_COMPILE_COMMANDS=ON
export MAKEFLAGS="-j$(nproc)"
if (( $+commands[ninja] )); then
  export CMAKE_GENERATOR=Ninja
fi

# volta (JS toolchain as code)
# https://docs.volta.sh/guide/getting-started
export VOLTA_HOME=$HOME/.volta
export PATH=$VOLTA_HOME/bin:$PATH

export KEEPASSDB="$HOME/.local/share/keepassxc/passwords.kdbx"

# vim: ft=zsh sw=2 ts=2 et
