# glow · ref cli/glow

Render Markdown in the terminal. `ref` uses it when installed.

| Command | Action |
|---|---|
| `glow` | Browse Markdown files in this directory |
| `glow README.md` | Render a file |
| `glow -p README.md` | Page through a rendered README |
| `glow -w 72 notes.md` | Wrap at 72 columns |
| `glow -s dark file.md` | Force the dark style |
| `glow -s light file.md` | Force the light style |
| `cat file.md \| glow -` | Render from stdin |

In the pager, press `/` to search, `n` for next and `q` to quit.
