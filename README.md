# references

Personal cheat sheets you can read straight from the terminal.
Each Markdown file in this repository becomes a topic for the `ref` command.

```console
$ ref
cli
uv
$ ref uv        # opens uv.md in glow (or less)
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
| `uv` | Moving from Conda or venv/pip to uv |

## Add your own

1. Create a lowercase file such as `docker.md` in the references directory.
2. Run `ref docker`.

Files that start with an uppercase letter (`README.md`, `CONTRIBUTING.md`)
are treated as project docs and are not listed by `ref`.

## Make it yours

Fork the repository, then add, edit or delete sheets freely. Your
fork is your personal collection. If you write a sheet others would
find useful, see [CONTRIBUTING.md](CONTRIBUTING.md) to send it back.

## License

[MIT](LICENSE)
