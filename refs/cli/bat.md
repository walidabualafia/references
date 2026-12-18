# bat · ref cli/bat

A `cat` with syntax highlighting, line numbers and Git changes.

| Command | Action |
|---|---|
| `bat ~/.zshrc` | Inspect shell config with line numbers |
| `bat -r 10:30 main.py` | Read lines 10 through 30 |
| `bat -r 40:` | From line 40 to the end |
| `bat -p file` | Plain: no line numbers or borders |
| `bat -pp file` | Plain and no pager, like cat |
| `bat -A file` | Show tabs, spaces and line endings |
| `bat -l json` | Set the language, e.g. for stdin |
| `bat -d file` | Only lines changed since the last commit |
| `bat a.txt b.txt` | Several files in sequence |

## Pipes and themes

| Command | Action |
|---|---|
| `curl -s URL \| bat -l html` | Highlight piped input |
| `bat --list-languages` | Supported languages |
| `bat --list-themes` | Available themes |
| `export BAT_THEME=Nord` | Set a default theme |

When output goes to a pipe, bat prints plain text like cat.
Force colors for previews with `--color=always`.
