# gh · ref cli/gh

The GitHub CLI. Start with `gh auth login`.

## Pull requests

| Command | Action |
|---|---|
| `gh pr list` | Open pull requests |
| `gh pr create` | Open a PR for this branch |
| `gh pr create --fill` | Use commit messages for title and body |
| `gh pr checkout 42` | Check out PR 42 locally |
| `gh pr view --web` | Open this branch's PR in the browser |
| `gh pr checks` | CI status for this branch's PR |
| `gh pr diff 42` | Show a PR's diff |

## Issues, CI and repos

| Command | Action |
|---|---|
| `gh issue list` | Open issues |
| `gh issue create` | File an issue |
| `gh run list` | Recent workflow runs |
| `gh run watch` | Follow a run until it finishes |
| `gh repo clone owner/name` | Clone a repository |
| `gh repo create name --public --source . --push` | Publish this directory |
| `gh repo fork --clone` | Fork and clone a repository |
| `gh browse` | Open the repository in the browser |
