# dotfiles

Personal configuration files for nvim, zsh, and tmux.

## Quick Install

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/otucher/dotfiles/main/install.sh)"
```

Or clone manually:
```bash
git clone https://github.com/otucher/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install.sh
```

## What's Included

### Neovim (`nvim/`)
- LazyVim-based configuration
- LSP support for Python (pyright) and Swift (sourcekit)
- Plugins: Copilot, DAP (debugging), vim-dadbod (databases), venv-selector
- Swift/Xcode development support

### Zsh (`zsh/`)
- Oh-my-zsh with powerlevel10k theme
- Plugins: git, zsh-autosuggestions, zsh-syntax-highlighting
- Vi keybindings
- Lazy-loaded nvm for faster shell startup

### Tmux (`tmux/`)
- Vim-style navigation and splits
- Vi copy mode with pbcopy integration
- Mouse support enabled

## What the Installer Does

1. Clones this repo to `~/dotfiles`
2. Installs oh-my-zsh (if not present)
3. Installs powerlevel10k theme
4. Installs zsh-autosuggestions and zsh-syntax-highlighting plugins
5. Creates symlinks for all configs
6. Backs up any existing configs to `*.backup`

## Prerequisites

Install these manually before running:
- [Homebrew](https://brew.sh/)
- neovim (`brew install neovim`)
- tmux (`brew install tmux`)

## Structure

```
dotfiles/
├── install.sh          # Curl-able installer
├── nvim/               # ~/.config/nvim
├── zsh/
│   ├── zshrc           # ~/.zshrc
│   └── p10k.zsh        # ~/.p10k.zsh
└── tmux/
    └── tmux.conf       # ~/.tmux.conf
```
