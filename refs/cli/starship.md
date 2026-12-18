# starship · ref cli/starship

A fast, configurable shell prompt. Config: `~/.config/starship.toml`.

| Command | Action |
|---|---|
| `starship explain` | Identify active prompt modules |
| `starship timings` | Find slow prompt modules |
| `starship config` | Edit the config file |
| `starship print-config` | Show the full computed config |
| `starship preset -l` | List built-in presets |
| `starship preset nerd-font-symbols -o ~/.config/starship.toml` | Apply a preset |

Slow prompt? Run `starship timings` inside the slow directory,
then disable or set `scan_timeout` for the worst module:

```toml
[nodejs]
disabled = true
```

Activation comes from `eval "$(starship init zsh)"` in ~/.zshrc.
