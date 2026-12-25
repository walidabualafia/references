# Tag past commits · ref github/tag

Give version numbers to commits that are already on `main`, one tag
per milestone. Replace the words in CAPITALS with your own.

To tag the newest commit and deploy it, see `ref github/release`.

## 1. Update main

```sh
git switch main
git pull --ff-only
```

## 2. Find the commits

| Command | What it shows |
|---|---|
| `git log --oneline --decorate -20` | Recent commits, with existing tags |
| `git tag -n --sort=-v:refname` | Existing tags, newest version first |
| `git show COMMIT --stat` | What one commit changed |
| `git branch --contains COMMIT` | Should list `main` |

Pick the commit that completed each milestone. The tag covers it and
everything before it.

## 3. Tag them, oldest first

```sh
git tag -a v0.1.0 COMMIT1 -m "Import and search"
git tag -a v0.2.0 COMMIT2 -m "Export to CSV"
```

`-a` makes an annotated tag, which stores a message, author and date.
Without a commit, `git tag` uses the one you are on.

## 4. Check before pushing

| Command | What it does |
|---|---|
| `git show v0.1.0 --stat` | Tag message and the commit it names |
| `git log --oneline v0.1.0..v0.2.0` | Commits new in `v0.2.0` |
| `git push --dry-run origin v0.1.0 v0.2.0` | Preview the push |

Wrong commit? Tags are easy to fix until they are pushed:
`git tag -d v0.1.0`, then tag again.

## 5. Push the tags

```sh
git push origin v0.1.0 v0.2.0
git ls-remote --tags origin      # confirm they are on GitHub
```

A plain `git push` does not send tags. Name them, as above, rather
than using `--tags`, which pushes every local tag.

**Push at most three tags at a time.** With more than three in one
push, GitHub creates no tag events, so tag workflows do not run.

## 6. Publish releases (optional)

A tag alone does not create a GitHub release.

```sh
gh release create v0.1.0 --verify-tag --notes-from-tag --latest=false
gh release create v0.2.0 --verify-tag --notes-from-tag
```

| Flag | Why |
|---|---|
| `--verify-tag` | Stop if the tag is not on GitHub yet |
| `--notes-from-tag` | Use the tag message as the notes |
| `--generate-notes` | Let GitHub write the notes instead |
| `--latest=false` | Do not mark an older version as latest |

## Fix common problems

| Problem | Fix |
|---|---|
| `tag already exists` when tagging | `git show TAG --stat` to see what it names |
| Push rejected, `already exists` | GitHub has that tag. Use the next number |
| Pushed by mistake, nobody uses it | `git push origin --delete TAG` |
