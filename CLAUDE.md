# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

Personal dotfiles repository managed with **chezmoi**. Currently contains zsh configuration files.

## Language Guidelines

- **Always communicate in Japanese**
- Write code comments in English

## Common Commands

```bash
# Apply configuration to home directory
chezmoi apply

# Preview changes before applying
chezmoi diff

# Edit a managed file
chezmoi edit ~/.zshrc

# Add a new dotfile to chezmoi management
chezmoi add ~/.config/some-config

# Reload shell after changes
source ~/.zshrc
```

## Architecture

### Chezmoi Naming Convention

Chezmoi uses special prefixes for source files:
- `dot_` → `.` (e.g., `dot_zshrc` becomes `~/.zshrc`)
- `private_` → file with 600 permissions
- `executable_` → file with executable bit set

### Current Configuration

| Source File | Target | Purpose |
|-------------|--------|---------|
| `dot_zshrc` | `~/.zshrc` | Shell config: aliases, PATH, tool initialization |
| `dot_zprofile` | `~/.zprofile` | Login shell: Git prompt, eza/zoxide setup |

### Shell Configuration Structure

`dot_zshrc` sources `dot_zprofile` on startup, so:
- **dot_zprofile**: Interactive shell features (prompt, completion, aliases for daily use)
- **dot_zshrc**: Environment setup (PATH, exports, tool initialization)
