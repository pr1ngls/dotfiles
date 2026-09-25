setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushdminus
setopt extendedglob

setopt globdots

function d () {
  if [[ -n $1 ]]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}

mdcd ()
{
    mkdir -p -- "$1" &&
       cd -P -- "$1"
}

winx ()
{
  vlc3 ~/videos/winx3/"$1.webm"
}

cdf() {
    cd "$(dirname "$1")" || return
}

alias cdg='cdf "$(livegrep)"'
