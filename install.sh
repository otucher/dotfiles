#!/bin/bash
set -e

DOTFILES_REPO="https://github.com/otucher/dotfiles.git"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"

# Backup helper
backup_if_exists() {
    if [ -e "$1" ] && [ ! -L "$1" ]; then
        echo "Backing up existing $1 to $1.backup"
        mv "$1" "$1.backup"
    elif [ -L "$1" ]; then
        echo "Removing existing symlink $1"
        rm "$1"
    fi
}

# Clone or update repo
if [ -d "$DOTFILES_DIR/.git" ]; then
    echo "Dotfiles already cloned, pulling latest..."
    git -C "$DOTFILES_DIR" pull
else
    echo "Cloning dotfiles..."
    git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

echo "Installing dotfiles from $DOTFILES_DIR"

# Install oh-my-zsh if needed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
else
    echo "oh-my-zsh already installed"
fi

# Install powerlevel10k if needed
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
    backup_if_exists "$P10K_DIR"
    echo "Installing powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
    echo "powerlevel10k already installed"
fi

# Install zsh-autosuggestions if needed
AUTOSUGGESTIONS_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
if [ ! -d "$AUTOSUGGESTIONS_DIR" ]; then
    backup_if_exists "$AUTOSUGGESTIONS_DIR"
    echo "Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$AUTOSUGGESTIONS_DIR"
else
    echo "zsh-autosuggestions already installed"
fi

# Install zsh-syntax-highlighting if needed
SYNTAX_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
if [ ! -d "$SYNTAX_DIR" ]; then
    backup_if_exists "$SYNTAX_DIR"
    echo "Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$SYNTAX_DIR"
else
    echo "zsh-syntax-highlighting already installed"
fi

# Create config directory if needed
mkdir -p ~/.config

# Neovim
backup_if_exists ~/.config/nvim
ln -s "$DOTFILES_DIR/nvim" ~/.config/nvim
echo "Linked nvim config"

# Zsh
backup_if_exists ~/.zshrc
backup_if_exists ~/.p10k.zsh
ln -s "$DOTFILES_DIR/zsh/zshrc" ~/.zshrc
ln -s "$DOTFILES_DIR/zsh/p10k.zsh" ~/.p10k.zsh
echo "Linked zsh config"

# Tmux
backup_if_exists ~/.tmux.conf
ln -s "$DOTFILES_DIR/tmux/tmux.conf" ~/.tmux.conf
echo "Linked tmux config"

echo ""
echo "Dotfiles installed! Restart your terminal or run: exec zsh"
