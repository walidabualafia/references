# Source once from ~/.zshrc. Each refs/NAME.md in this repository
# becomes `ref NAME`.
#
# The repository defaults to ~/.references; set REF_DIR to use another.
ref() {
  emulate -L zsh
  local root="${REF_DIR:-$HOME/.references}/refs" name file
  if (( $# == 0 )); then
    local -a docs
    docs=("$root"/*.md(N.))
    if (( $#docs )); then
      print -rl -- "${docs[@]:t:r}"
    else
      print -r -- "Save a Markdown file in $root to get started."
    fi
    return 0
  fi
  if (( $# != 1 )) || [[ -z $1 || $1 == */* ]]; then
    print -u2 'Usage: ref [name]'
    return 2
  fi
  name=${1%.md}
  file="$root/$name.md"
  if [[ ! -f $file || ! -r $file ]]; then
    print -ru2 -- "No readable reference at $file. Run ref to list topics."
    return 1
  fi
  if [[ ! -t 1 ]]; then
    command cat "$file"
  elif (( $+commands[glow] )); then
    command glow -p "$file"
  else
    command less "$file"
  fi
}
