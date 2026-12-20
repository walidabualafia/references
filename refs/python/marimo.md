# marimo · ref python/marimo

Reactive Python notebooks stored as plain `.py` files. Running a
cell reruns every cell that uses its variables.

## Install or run once

| Command | Action |
|---|---|
| `uv add marimo` | Add to the current project |
| `uv run marimo edit` | Open the notebook browser here |
| `uvx marimo edit nb.py` | Try it without installing |
| `uvx marimo tutorial intro` | Interactive introduction |

## Edit and run

| Command | Action |
|---|---|
| `marimo edit nb.py` | Create or edit a notebook |
| `marimo new` | Start an empty, unnamed notebook |
| `marimo edit --sandbox nb.py` | Isolated env from inline deps |
| `marimo edit --watch nb.py` | Reload when saved in your editor |
| `marimo edit --headless -p 2718` | Serve without opening a browser |
| `marimo run nb.py` | Serve as a read-only app |
| `marimo run --include-code nb.py` | App with code viewable |
| `python nb.py` | Run top to bottom as a script |
| `python nb.py --n 3` | Pass args, read with `mo.cli_args()` |

`--sandbox` uses uv and stores dependencies as PEP 723 metadata
at the top of the file, so the notebook carries its own setup.

## Convert and export

| Command | Action |
|---|---|
| `marimo convert nb.ipynb -o nb.py` | Jupyter to marimo |
| `marimo export ipynb nb.py -o nb.ipynb` | marimo to Jupyter |
| `marimo export html nb.py -o nb.html` | Run, save static HTML |
| `marimo export html-wasm nb.py -o site/` | WASM app, no server |
| `marimo export script nb.py -o flat.py` | Flat Python script |
| `marimo export md nb.py -o nb.md` | Markdown with code fences |
| `marimo export pdf nb.py -o nb.pdf` | PDF |

Add `--watch` to an export to rebuild on save, `-f` to overwrite.

## Check and configure

| Command | Action |
|---|---|
| `marimo check nb.py` | Lint notebook structure |
| `marimo check --fix *.py` | Fix issues in place |
| `marimo config show` | Current settings and file location |
| `marimo shell-completion` | Install completions for your shell |

## Rules that differ from Jupyter

- A variable can be defined in only one cell.
- Cell order doesn't matter; dependencies decide what runs.
- Deleting a cell deletes its variables from memory.
- Mutations like `df.drop(..., inplace=True)` aren't tracked.
  Create a new variable or mutate in the defining cell.
- Names starting with `_` are local to their cell.
- The last expression in a cell is its output.

```python
import marimo as mo
n = mo.ui.slider(1, 10)   # UI element: show it as a cell's output
mo.md(f"n squared is **{n.value ** 2}**")   # in another cell
```
