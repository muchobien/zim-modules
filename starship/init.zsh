() {
  local command=${commands[starship]}
  if [[ -z $command || $command == */shims/* ]]; then
    if (( ${+commands[mise]} )); then
      command=$(mise which starship 2>/dev/null)
    elif (( ${+commands[asdf]} )); then
      command=$(asdf which starship 2>/dev/null)
    fi
  fi
  [[ -x $command ]] || return 1

  local header="# ${command} init zsh"
  local initfile=$1/starship-init.zsh
  local compfile=$1/functions/_starship
  if [[ ! -e $initfile || ! -e $compfile || $initfile -ot $command || $initfile -ot $1/init.zsh ]] \
      || [[ $(<$initfile) != ${header}$'\n'* ]]; then
    local script
    script=$(PATH=${command:h}:$PATH $command init zsh --print-full-init) || return 1
    $command completions zsh >| $compfile
    print -rl -- $header $script >| $initfile
    zcompile -UR $initfile
  fi

  source $initfile
} ${0:h}
