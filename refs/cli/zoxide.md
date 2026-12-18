# zoxide · ref cli/zoxide

A smarter `cd` that learns the directories you use.
Visit a folder once with `cd` so zoxide learns it.

## Jump

| Command | Where you go |
|---|---|
| `z foo` | Best match for foo |
| `z foo bar` | A bar directory under foo |
| `zi` | Pick from visited directories |
| `zi bar` | Pick among matching bar directories |
| `z -` | Previous directory |
| `z` | Home |
| `z ..` | Parent, like `cd ..` |

Matches rank by frequency and recency. The last word must match
the final path component, so `z foo bar` finds `.../foo/x/bar`.

## Manage the database

| Command | Action |
|---|---|
| `zoxide query foo` | Print the best match without jumping |
| `zoxide query -l` | List known directories by rank |
| `zoxide add ~/code/foo` | Teach a directory without visiting |
| `zoxide remove ~/old/foo` | Forget a directory |
| `zoxide edit` | Review and edit entries interactively |

`zi` needs fzf. The `z` and `zi` commands come from
`eval "$(zoxide init zsh)"` in ~/.zshrc.
