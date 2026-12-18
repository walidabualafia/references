# git · ref cli/git

Everyday Git commands.

## Look

| Command | Action |
|---|---|
| `git status -sb` | Branch and changed files |
| `git diff` | Unstaged changes |
| `git diff --staged` | Changes about to be committed |
| `git log --oneline --graph -20` | Recent history as a graph |
| `git log -p -- path` | History of one file, with diffs |
| `git show HEAD` | The last commit |
| `git blame -L 10,30 file` | Who changed lines 10 to 30 |

## Change

| Command | Action |
|---|---|
| `git add -p` | Stage changes hunk by hunk |
| `git commit -m "msg"` | Commit staged changes |
| `git commit --amend` | Edit the last commit |
| `git restore file` | Discard unstaged changes to a file |
| `git restore --staged file` | Unstage a file |
| `git stash` / `git stash pop` | Shelve and restore work |

## Branches and remotes

| Command | Action |
|---|---|
| `git switch -c feature` | Create and switch to a branch |
| `git switch main` | Switch branch |
| `git branch -d feature` | Delete a merged branch |
| `git pull --rebase` | Update, replaying your commits on top |
| `git push -u origin HEAD` | Push a new branch and track it |
| `git fetch --prune` | Update remotes, drop deleted branches |

Undo a pushed commit safely with `git revert <commit>`.
