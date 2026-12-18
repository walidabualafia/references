# uv for Conda and venv users

Run project commands from the repository root. The project's local
`.venv` replaces the named environment you used to activate.

## Start a project

```sh
uv init demo --python 3.13
cd demo
uv add requests
uv add --dev pytest
uv run python -c 'import requests; print(requests.__version__)'
```

For an existing checkout with a committed lockfile, run `uv sync --locked`.
It fails if the lockfile needs updating. Use `uv sync` to allow updates.

## Environment and execution

| Conda or venv | uv |
|---|---|
| conda create -n demo python=3.13 | uv init demo --python 3.13 |
| python -m venv .venv | uv venv |
| conda activate demo | source .venv/bin/activate |
| conda deactivate | deactivate |
| python | uv run python |
| python main.py | uv run python main.py |
| pytest -q | uv run pytest -q |

After `uv init`, enter the directory and run `uv sync`, `uv add` or
`uv run` to create the environment. Activation is optional with `uv run`.

## Project dependencies

| Conda or pip | uv |
|---|---|
| conda install numpy | uv add numpy |
| conda remove numpy | uv remove numpy |
| pip install pytest | uv add --dev pytest |
| pip install -U numpy | uv sync --upgrade-package numpy |
| pip list | uv pip list |
| pip freeze | uv pip freeze |
| pipdeptree | uv tree |

Upgrades respect the version constraints in `pyproject.toml`.
Commit that file and `uv.lock`. Ignore `.venv/`.

## Choose Python

```sh
uv python list --only-installed
uv python install 3.13
uv python pin 3.13
uv run python -c 'import sys; print(sys.executable)'
```

The pin selects the interpreter for this directory. It must satisfy
the project's `requires-python` range. Commit `.python-version` if
teammates should use the same interpreter version.

## Keep an existing pip workflow

```sh
uv venv --python 3.13
uv pip install -r requirements.txt
uv pip check
```

Use `uv pip install` for environment-only changes. A later `uv sync`
can remove undeclared packages. Use `uv add` for lasting changes.

## Migrate a project

- For a directory without a pyproject.toml, run `uv init --bare`.
- Import direct requirements with `uv add -r requirements.txt`.
- If you have direct dependencies in requirements.in and a frozen
  requirements.txt, use `uv add -r requirements.in -c requirements.txt`.
- For Conda environment.yml, identify Python dependencies first.
  Keep Conda for native libraries or channel-specific builds you need.
  uv sync cannot read environment.yml.

## One-off work

```sh
uv run --with pandas python analysis.py
uvx ruff check .
uv tool install httpie
uv tool list
```

Use `uvx` for a temporary tool. Use `uv run ruff check .` when Ruff
is already pinned in the project.

## Export for pip

```sh
uv export --locked --no-dev --no-emit-project -o requirements.txt
```

This writes a generated production dependency list. Keep any
hand-maintained requirements file under a different name.
