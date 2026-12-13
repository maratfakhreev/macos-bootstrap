# Use the nearest .nvmrc. Skip version lookups outside Node projects.
load_nvmrc() {
  local dir=$PWD
  while [[ $dir != / && ! -f $dir/.nvmrc ]]; do
    dir=${dir:h}
  done

  if [[ -f $dir/.nvmrc ]]; then
    local requested="$(<"$dir/.nvmrc")"
    local target="$(nvm version "$requested")"
    if [[ $target != N/A && $target != "$(nvm current)" ]]; then
      nvm use || return
    fi
    _nvmrc_active=1
  elif [[ -n ${_nvmrc_active:-} ]]; then
    nvm use --silent default || return
    unset _nvmrc_active
  fi
}
