---
name: new-ref
description: Write a terminal cheat sheet for the `ref` command in this references repo. Use when the user asks to create, generate, add or write a reference, ref, or cheat sheet for a tool, library, command or workflow (e.g. "make a ref for docker", "/new-ref python/pytest", "add a reference on rebasing"), or to update or expand an existing one.
argument-hint: "[group/]topic, e.g. docker or python/pytest"
---

# Write a reference sheet

Produce one Markdown file at `refs/<group>/<topic>.md` that reads well
in `ref <topic>` (glow or less, in a terminal) and is correct for the
version the user actually has.

## 1. Locate the repo and the file

- The repo is the current directory if it holds `ref.zsh` and `refs/`;
  otherwise `${REF_DIR:-$HOME/.references}`.
- Run `find refs -name '*.md' | sort` to see existing groups and sheets.
- Choose the path:
  - Use the user's `group/topic` if given.
  - Otherwise pick an existing group that fits (`cli/` for terminal
    tools, `python/` for Python libraries, `github/` for GitHub
    workflows). Create a new lowercase group only if none fits.
  - Names: lowercase letters, digits and hyphens. The file name is
    what people type after `ref`, so keep it short and obvious.
- If a sheet for the topic already exists anywhere under `refs/`,
  read it and update it rather than writing a second one. Ask before
  replacing large parts of a sheet the user wrote.
- If the request is vague ("a ref for Docker" could be the CLI,
  Compose, or Dockerfiles), pick the most likely scope, state it in
  one line, and proceed. Ask only if the choice changes the sheet
  completely.

## 2. Research from the source of truth

Sheets must work for the user's install, not for memory of an older
release.

- If the tool is installed: run `TOOL --version`, `TOOL --help`,
  `TOOL SUBCOMMAND --help` and `man TOOL` as needed. Confirm every
  flag and subcommand you plan to include.
- If it is a library: check the installed version (`uv pip show`,
  `npm ls`, etc.) and its CLI help or official docs.
- If it is not installed, use the official documentation for the
  current release. Do not install anything without asking. Tell the
  user which parts you could not run.
- For workflows (release, sync, deploy), read the existing sheets in
  that group and check commands the same way.
- Never include a flag or command you have not confirmed. Drop it
  instead.

## 3. Write it in the house style

Match the existing sheets; read one or two first (for example
`refs/python/marimo.md` for a tool, `refs/github/release.md` for a
workflow).

- Line 1: `# Name · ref group/topic`. Exactly one `#` heading.
- Then one or two sentences: what it is, or what the workflow does.
- `##` sections by task, in the order people need them
  (install or start, everyday use, less common, troubleshooting).
- Tables of `| Command | Action |` (or `| Command | What it does |`).
  Short, specific descriptions; start with the command people will
  use most.
- Multi-step recipes go in fenced `sh` blocks with a one-line lead-in.
- Gotchas go in a sentence or two under the table they belong to.
- Workflows: number the steps (`## 1. Tag the release`), write
  placeholders in CAPITALS and say so once near the top.
- Wrap prose and code at 72 characters. Tables may run longer.
- Point to related sheets with `ref group/topic`.
- Aim for about 30 to 90 lines. Cover what gets used weekly, not
  every flag.
- The repo is public: use generic examples (`foo`, `bar`, `OWNER/REPO`,
  `HOST`), never the user's own project names, hosts, paths or
  accounts.

## 4. Check

Run these from the repo root and fix anything they report:

```sh
.claude/skills/new-ref/check-ref.sh refs/GROUP/TOPIC.md
zsh -c 'REF_DIR=$PWD; source ./ref.zsh; ref GROUP/TOPIC' | head -20
```

Also confirm `ref TOPIC` (without the group) opens it, unless another
sheet has the same name.

## 5. Register and report

- Add a row to the "Included sheets" table in `README.md`, keeping
  its format: `` | `group/topic` | Short description | ``.
- Do not commit. Tell the user the path, the `ref` command to open
  it, the version it was checked against, and anything you could not
  verify.
