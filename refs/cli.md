# Mac terminal · ref cli

**Start with five**   `eza -la` list · `zi` jump · `Ctrl-R` recall
· `fd config` find names · `rg TODO` search text

## eza · list files

| Command | What you get |
|---|---|
| `eza` | Compact listing |
| `eza -la` | Details, including hidden files |
| `eza -la --git` | Git status beside each entry |
| `eza -T -L 2` | Directory tree, two levels deep |
| `eza -l --sort=modified -r` | Newest changes first |

## zoxide · jump to familiar directories

Visit a folder once with `cd` so zoxide learns it.

| Command | Where you go |
|---|---|
| `z foo` | Best match for foo |
| `z foo bar` | A bar directory under foo |
| `zi` | Pick from visited directories |
| `zi bar` | Pick among matching bar directories |
| `z -` | Previous directory |
| `z` | Home |

## fzf · pick interactively

| Key or command | Action |
|---|---|
| `Ctrl-R` | Find a previous command by typing fragments |
| `Ctrl-T` | Insert a path at the cursor |
| `Esc` then `c` | Pick a directory and enter it |
| `fzf` | Pick a file and print its path |

Type to filter, use ↑ / ↓ to move, Enter to select, Esc to cancel.
Shortcuts require fzf's Zsh integration. Try typing `bat ` with a
trailing space, pressing Ctrl-T, then choosing a file.

## fd · find names   /   rg · search contents

| Command | What it finds |
|---|---|
| `fd config` | Names containing config |
| `fd -e py` | Python files |
| `fd -t d api` | Directories matching api |
| `fd -H zsh ~/.config` | Include hidden paths under ~/.config |
| `rg -n TODO` | Matches with line numbers |
| `rg -i timeout` | Any capitalization |
| `rg -t py 'import os'` | Matches in Python files |
| `rg -l DATABASE_URL` | Filenames only |

## bat · read files   /   glow · render Markdown

| Command | Action |
|---|---|
| `bat ~/.zshrc` | Inspect shell config with line numbers |
| `bat -r 10:30 main.py` | Read lines 10 through 30 |
| `glow -p README.md` | Page through a rendered README |
| `ref` / `ref uv` | List topics / open the Python sheet |

In less, press `/` to search, `n` for next and `q` to quit.

## Combine them

Pick a file by name and preview its first 80 lines as you scroll.

```sh
fd -t f | fzf --preview 'bat --color=always -r 1:80 -- {}'
```

Find files containing a word, then narrow the list by filename.

```sh
rg -l timeout | fzf
```

## Project tools

| Command | Action |
|---|---|
| `git status -sb` | Branch and changed files |
| `gh pr list` | Open pull requests |
| `uv sync` | Match .venv to the project |
| `uv add requests` | Add a Python dependency |
| `uv run pytest` | Run project tests |
| `mise current` | Active tool versions |
| `mise use node@24` | Set Node 24 for this project |
| `jq '.scripts' package.json` | Read npm scripts |
| `yq '.services' compose.yaml` | Read Compose services |

## Mac maintenance

| Command | Action |
|---|---|
| `brew info eza` | Inspect a package |
| `brew leaves` | List formulae no other formula needs |
| `brew list --cask` | List installed casks |
| `brew outdated` | Check available upgrades |
| `starship explain` | Identify active prompt modules |
| `starship timings` | Find slow prompt modules |

Missing shortcuts? Run `type z zi ref` and `bindkey '^R'` to check
what the current Zsh session loaded.
