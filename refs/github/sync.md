# Sync a repo · ref github/sync

Bring a local clone up to date with GitHub.

## After a PR is merged

```sh
git switch main
git pull --ff-only --prune
git switch -c feature/next-thing
```

| Flag | Why |
|---|---|
| `--ff-only` | Stop if `main` has diverged, instead of merging |
| `--prune` | Forget branches that were deleted on GitHub |

**Commit before you switch branches.** Otherwise uncommitted changes
come along with you.

## While on a feature branch

| Command | What it does |
|---|---|
| `git fetch --prune origin main:main` | Update `main` without leaving |
| `git fetch origin` | Download news, change no files |
| `git rebase origin/main` | Put your commits on top of new `main` |
| `git rebase --abort` | Conflicts? Back to where you were |

Commit before rebasing. If the branch was already pushed, follow with
`git push --force-with-lease`. Never force-push `main`.

## Where am I?

| Command | What it shows |
|---|---|
| `git status -sb` | Branch, changed files, ahead or behind |
| `git branch -vv` | Every branch. `gone` means deleted on GitHub |
| `git log --oneline main..HEAD` | Commits only on this branch |
| `git log --oneline HEAD..origin/main` | What you are missing |

Run `git fetch` first. These only know what was last downloaded.

## Fix common problems

| Problem | Fix |
|---|---|
| Switched to `main` before committing | `git switch my-branch` |
| Changed files on `main` | `git switch -c feature/name` |
| Switch refused, files would be lost | Commit, or `git stash -u` |
| Bring stashed work back | `git stash pop` |
| `pull --ff-only` refused | `git log origin/main..main` |

That last one lists commits that are only on your local `main`. Keep
them with `git switch -c rescue` before changing anything else.

## Delete old branches

| Command | What it does |
|---|---|
| `git branch -d name` | Delete, if Git can see it was merged |
| `git branch -D name` | Delete anyway |

After a **squash** merge Git often cannot tell, so `-d` refuses.
Check that `gh pr view name` says MERGED, then use `-D`.
