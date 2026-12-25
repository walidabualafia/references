# Contributing

Thanks for helping out. New sheets, fixes to existing ones and
improvements to `ref.zsh` are all welcome.

## Adding a sheet

- Save it as `refs/topic.md`, using lowercase letters, digits and
  hyphens. The name is what people type after `ref`. Subfolders such
  as `refs/python/pytest.md` are fine for grouping related sheets.
- Start with a single `# Title` line.
- Keep it scannable. Use short sections, prefer tables of
  `command | what it does`, and keep explanations to a line or two.
- Keep lines at about 72 characters so the sheet reads well in
  `less` and narrow terminals.
- Prefer widely available tools, and say when a command is
  OS-specific.
- Check that it renders: `ref topic`, or `glow -p refs/topic.md`.

A minimal skeleton:

```markdown
# Tool name · ref topic

One sentence on what this sheet is for.

## Section

| Command | What it does |
|---|---|
| `tool --flag` | Short description |
```

### With Claude Code

The repo ships a `/new-ref` skill. Run `claude` in the repo, then
`/new-ref docker` or `/new-ref python/pytest`. It checks commands
against your installed version, writes the sheet in this style and
runs the style checker. You can run the checker yourself:

```sh
.claude/skills/new-ref/check-ref.sh refs/python/pytest.md
```

## Changing `ref.zsh`

- Keep it dependency-free beyond zsh. glow stays optional.
- Run `zsh -n ref.zsh` to check syntax, then source it and try
  `ref`, `ref <topic>`, `ref <folder>/<topic>`, `ref missing` and
  `ref ../x`.

## Pull requests

1. Fork and create a branch.
2. Make your change and check it with `ref`.
3. Open a pull request describing what you added or changed.

Personal or very niche sheets are better kept in your fork.
That's what forks are for.
