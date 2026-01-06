# dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

## Managed Files

| Source | Target | Description |
|--------|--------|-------------|
| `dot_zshrc` | `~/.zshrc` | Zsh config: aliases, PATH, tool initialization |
| `dot_zprofile` | `~/.zprofile` | Login shell: Git prompt, eza/zoxide setup |
| `dot_claude/` | `~/.claude/` | Claude Code config: custom commands, skills |
| `private_dot_config/nvim/` | `~/.config/nvim/` | Neovim config (LazyVim) |
| `private_dot_config/aerospace/` | `~/.config/aerospace/` | AeroSpace config (macOS tiling window manager) |

## Installation

### 1. Install chezmoi

```bash
# macOS (Homebrew)
brew install chezmoi

# Linux (curl)
sh -c "$(curl -fsLS get.chezmoi.io)"

# Other methods: https://www.chezmoi.io/install/
```

### 2. Initialize and apply dotfiles

```bash
# Clone and initialize (first time only)
chezmoi init https://github.com/<username>/dotfiles.git

# Preview changes before applying
chezmoi diff

# Apply configuration
chezmoi apply
```

One-liner to init and apply:

```bash
chezmoi init --apply https://github.com/<username>/dotfiles.git
```

### 3. Reload shell

```bash
source ~/.zshrc
```

## Dependencies

### Required

- [chezmoi](https://www.chezmoi.io/) - Dotfiles manager
- [Zsh](https://www.zsh.org/) - Shell

### Recommended

| Tool | Purpose | Install |
|------|---------|---------|
| [eza](https://github.com/eza-community/eza) | Modern `ls` replacement | `brew install eza` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Smarter `cd` | `brew install zoxide` |
| [Neovim](https://neovim.io/) | Text editor | `brew install neovim` |
| [rbenv](https://github.com/rbenv/rbenv) | Ruby version manager | `brew install rbenv` |
| [pyenv](https://github.com/pyenv/pyenv) | Python version manager | `brew install pyenv` |
| [anyenv](https://github.com/anyenv/anyenv) | Manage *env tools | `brew install anyenv` |

### macOS only

| Tool | Purpose | Install |
|------|---------|---------|
| [AeroSpace](https://github.com/nikitabobko/AeroSpace) | Tiling window manager | `brew install --cask nikitabobko/tap/aerospace` |

## Usage

```bash
# Check pending changes
chezmoi diff

# Apply changes
chezmoi apply

# Add local changes to chezmoi
chezmoi add ~/.zshrc

# Edit managed file directly
chezmoi edit ~/.zshrc

# Check status
chezmoi status
```

## Directory Structure

```
.
├── CLAUDE.md                          # Claude Code guidance
├── README.md                          # This file
├── dot_zshrc                          # → ~/.zshrc
├── dot_zprofile                       # → ~/.zprofile
├── dot_claude/                        # → ~/.claude/
│   ├── CLAUDE.md
│   ├── settings.json
│   ├── agents/
│   ├── commands/
│   └── skills/
└── private_dot_config/                # → ~/.config/ (600 permissions)
    ├── aerospace/
    │   └── aerospace.toml
    └── nvim/
        ├── init.lua
        └── lua/
```

## Chezmoi Naming Convention

Chezmoi uses special prefixes for source files:

| Prefix | Effect |
|--------|--------|
| `dot_` | Converted to `.` (e.g., `dot_zshrc` → `.zshrc`) |
| `private_` | Created with 600 permissions |
| `executable_` | Created with executable bit |
| `readonly_` | Created as read-only |

## License

Personal dotfiles. Feel free to use as reference.
