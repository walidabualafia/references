# eza · ref cli/eza

A modern replacement for `ls`, with colors, Git status and trees.

## Listing

| Command | What you get |
|---|---|
| `eza` | Compact listing |
| `eza -la` | Details, including hidden files |
| `eza -la --git` | Git status beside each entry |
| `eza -l --sort=modified -r` | Newest changes first |
| `eza -l --sort=size -r` | Largest files first |
| `eza -D` | Directories only |
| `eza -l --group-directories-first` | Directories before files |
| `eza --icons=auto` | Icons, when the terminal font has them |

## Trees

| Command | What you get |
|---|---|
| `eza -T -L 2` | Directory tree, two levels deep |
| `eza -T --git-ignore` | Tree without files .gitignore excludes |
| `eza -lT -L 2 --total-size` | Tree with directory sizes |

Tip: alias `ls` and `ll` in ~/.zshrc, e.g. `alias ll='eza -la --git'`.
