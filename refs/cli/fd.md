# fd · ref cli/fd

A fast, friendly `find`. Respects .gitignore and skips hidden files
by default. Patterns are regular expressions.

| Command | What it finds |
|---|---|
| `fd config` | Names containing config |
| `fd -e py` | Python files |
| `fd -t d api` | Directories matching api |
| `fd -t f` | All regular files |
| `fd -H zsh ~/.config` | Include hidden paths under ~/.config |
| `fd -I node_modules` | Include files .gitignore excludes |
| `fd -g '*.test.ts'` | Match a glob instead of a regex |
| `fd -d 2 readme` | At most two levels deep |
| `fd -E node_modules js` | Exclude a directory or glob |
| `fd --changed-within 2weeks` | Recently modified files |
| `fd -s Makefile` | Case-sensitive search |

Search is smart-case: all lowercase ignores case, any capital
letter makes it case-sensitive.

## Act on results

| Command | Action |
|---|---|
| `fd -e py -x wc -l` | Run a command once per file |
| `fd -e py -X wc -l` | Run one command with all files |
| `fd -e log -X rm` | Delete matching files (check first!) |
| `fd -l -e md` | Detailed listing of matches |

In `-x` commands, `{}` is the path, `{/}` the basename and
`{.}` the path without extension.
