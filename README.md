# references

Personal cheat sheets you can read straight from the terminal.
Each Markdown file in [`refs/`](refs), at any depth, becomes a topic for
the `ref` command.

```console
$ ref
cli
uv
$ ref uv        # opens refs/uv.md in glow (or less)
$ ref cli | rg fzf
```

## Install

Requires zsh. [glow](https://github.com/charmbracelet/glow) is optional
but recommended; without it, `ref` falls back to `less`.

```sh
git clone https://github.com/<you>/references.git ~/.references
echo 'source ~/.references/ref.zsh' >> ~/.zshrc
exec zsh
```

Cloned somewhere else? Set `REF_DIR` before sourcing:

```sh
export REF_DIR="$HOME/code/references"
source "$REF_DIR/ref.zsh"
```

## Included sheets

| Topic | What it covers |
|---|---|
| `cli` | Modern macOS terminal tools: eza, zoxide, fzf, fd, rg, bat, glow, and friends |
| `cli/<tool>` | One sheet per tool: bat, brew, eza, fd, fzf, gh, git, glow, jq, mise, rg, starship, yq, zoxide |
| `cli/uv` | Moving from Conda or venv/pip to uv |
| `github/release` | Tag a version, wait for the build, deploy by digest, roll back |
| `github/sync` | Update a local clone, rebase a branch, delete old branches |
| `github/tag` | Tag past commits as versions, push the tags, publish releases |
| `python/marimo` | Reactive notebooks: edit, run as apps, convert and export |

## Add your own

1. Create a file such as `refs/docker.md`.
2. Run `ref docker`.

Group sheets in subfolders if you like. `refs/python/pytest.md` opens with
`ref python/pytest`, or just `ref pytest` as long as no other sheet has
that name. When two sheets share a name, `ref` lists both so you can
pick.

```text
.
├── ref.zsh          # the ref command
└── refs/            # one Markdown file per topic
    ├── cli.md
    └── uv.md
```

## Make it yours

Fork the repository, then add, edit or delete sheets freely. Your
fork is your personal collection. If you write a sheet others would
find useful, see [CONTRIBUTING.md](CONTRIBUTING.md) to send it back.

## License

[MIT](LICENSE)
