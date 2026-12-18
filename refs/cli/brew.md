# brew · ref cli/brew

Homebrew, the macOS package manager.

## Find and install

| Command | Action |
|---|---|
| `brew search eza` | Find packages |
| `brew info eza` | Inspect a package |
| `brew install eza` | Install a formula |
| `brew install --cask firefox` | Install a GUI app |
| `brew uninstall eza` | Remove a package |

## What you have

| Command | Action |
|---|---|
| `brew leaves` | List formulae no other formula needs |
| `brew list --cask` | List installed casks |
| `brew deps --tree eza` | What a package depends on |
| `brew uses --installed openssl@3` | What needs a package |

## Keep it current

| Command | Action |
|---|---|
| `brew update` | Refresh package lists |
| `brew outdated` | Check available upgrades |
| `brew upgrade` | Upgrade everything |
| `brew cleanup` | Remove old versions and caches |
| `brew doctor` | Diagnose problems |
| `brew bundle dump` | Write a Brewfile of what you have |
| `brew bundle` | Install from a Brewfile |
