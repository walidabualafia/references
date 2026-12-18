# rg · ref cli/rg

ripgrep: fast search of file contents. Respects .gitignore and skips
hidden and binary files by default. Patterns are regular expressions.

| Command | What it finds |
|---|---|
| `rg -n TODO` | Matches with line numbers |
| `rg -i timeout` | Any capitalization |
| `rg -S timeout` | Smart case: ignore case unless you type a capital |
| `rg -w id` | Whole word only |
| `rg -F 'a.b(c)'` | Literal text, no regex |
| `rg -t py 'import os'` | Matches in Python files |
| `rg -T js foo` | Exclude JavaScript files |
| `rg -g '*.toml' version` | Only files matching a glob |
| `rg -g '!tests/' foo` | Skip a directory |
| `rg -l DATABASE_URL` | Filenames only |
| `rg -c TODO` | Match count per file |
| `rg -C 3 panic` | Three lines of context around matches |
| `rg -v '^#' .env` | Lines that do not match |
| `rg -o 'v\d+\.\d+'` | Only the matching part |

## Widen the search

| Command | Action |
|---|---|
| `rg --hidden foo` | Include hidden files |
| `rg -uu foo` | Include hidden and .gitignore'd files |
| `rg --files` | List files rg would search |
| `rg --type-list` | Show known file types |

## Replace (preview only)

`rg old -r new` prints matches with the replacement applied.
It does not edit files.
