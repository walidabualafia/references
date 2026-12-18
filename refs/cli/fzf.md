# fzf · ref cli/fzf

An interactive fuzzy finder for any list: files, history, branches.

## Shell shortcuts

| Key | Action |
|---|---|
| `Ctrl-R` | Find a previous command by typing fragments |
| `Ctrl-T` | Insert a path at the cursor |
| `Esc` then `c` | Pick a directory and enter it |
| `**` then `Tab` | Complete a path, e.g. `vim **<Tab>` |

Shortcuts require fzf's Zsh integration:
`source <(fzf --zsh)` in ~/.zshrc. Try typing `bat ` with a
trailing space, pressing Ctrl-T, then choosing a file.

## In the finder

Type to filter, ↑ / ↓ to move, Enter to select, Esc to cancel.
`Tab` marks an entry when multi-select (`-m`) is on.

| Query | Matches |
|---|---|
| `foo bar` | Both terms, in any order |
| `'foo` | Exactly foo, not fuzzy |
| `^foo` | Starts with foo |
| `.py$` | Ends with .py |
| `!test` | Does not contain test |
| `foo \| bar` | foo or bar |

## As a command

| Command | Action |
|---|---|
| `fzf` | Pick a file and print its path |
| `fzf -m` | Pick several files |
| `fzf -q foo` | Start with foo typed in |
| `fzf --preview 'bat --color=always {}'` | Preview while picking |
| `git branch \| fzf` | Pick from any list |

```sh
# Open the picked file in your editor
${EDITOR:-vim} "$(fzf)"
# Switch to a picked Git branch
git switch "$(git branch --format='%(refname:short)' | fzf)"
```
