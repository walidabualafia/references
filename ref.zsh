# Source once from ~/.zshrc. Every Markdown file under refs/, at any
# depth, becomes a topic named by its path without .md:
#   refs/cli.md        ->  ref cli
#   refs/python/uv.md  ->  ref python/uv  (or just ref uv, if unique)
#
# The repository defaults to ~/.references; set REF_DIR to use another.
ref() {
  emulate -L zsh
  setopt extended_glob
  local root="${REF_DIR:-$HOME/.references}/refs" name file
  local -a docs

  if (( $# == 0 )); then
    docs=("$root"/**/*.md(N.on))
    if (( $#docs )); then
      docs=("${(@)docs#$root/}")
      print -rl -- "${(@)docs%.md}"
    else
      print -r -- "Save a Markdown file in $root to get started."
    fi
    return 0
  fi

  name=${1%.md}
  if (( $# != 1 )) || [[ -z $name || $name == /* || /$name/ == */../* ]]; then
    print -u2 'Usage: ref [topic]   (run ref to list topics)'
    return 2
  fi

  file="$root/$name.md"
  if [[ ! -f $file && $name != */* ]]; then
    # Bare name: look for it in any subdirectory.
    docs=("$root"/**/$name.md(N.on))
    if (( $#docs > 1 )); then
      print -u2 "Several topics are named $name. Pick one:"
      docs=("${(@)docs#$root/}"); docs=("${(@)docs%.md}")
      print -rlu2 -- "${(@)docs/#/  }"
      return 1
    fi
    (( $#docs )) && file=$docs[1]
  fi

  if [[ ! -f $file || ! -r $file ]]; then
    print -ru2 -- "No readable reference for $name in $root. Run ref to list topics."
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
