# mise · ref cli/mise

Manages tool versions (Node, Python, Go, ...), environment variables
and project tasks. Config lives in `mise.toml`.

## Tool versions

| Command | Action |
|---|---|
| `mise current` | Active tool versions |
| `mise use node@24` | Set Node 24 for this project |
| `mise use -g python@3.13` | Set a global default |
| `mise install` | Install everything in mise.toml |
| `mise ls` | Installed and active versions |
| `mise ls-remote node` | Versions available to install |
| `mise outdated` | Tools with newer versions |
| `mise upgrade` | Upgrade outdated tools |
| `mise where node` | Install directory of a tool |
| `mise exec node@22 -- node -v` | Run once with another version |

## Tasks and health

| Command | Action |
|---|---|
| `mise run test` | Run the test task from mise.toml |
| `mise tasks` | List available tasks |
| `mise doctor` | Diagnose setup problems |

Activation comes from `eval "$(mise activate zsh)"` in ~/.zshrc.
