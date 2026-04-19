# Dotfiles

Configs for vim, tmux, zsh. Works on Linux (Ubuntu/Debian) and macOS.

## Prerequisites (Ubuntu/Debian)

    sudo apt update
    sudo apt install -y git curl vim-nox tmux zsh clangd clang-format clang-tidy
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt install -y nodejs

## Install

    git clone git@github.com:henrygustafson5-max/dotfiles.git ~/dotfiles
    cd ~/dotfiles
    ./install.sh
    sudo chsh -s $(which zsh) $USER

Log out and back in.

## What's included

- `vimrc` — vim-plug managing coc.nvim, auto-pairs, vim-code-dark
- `tmux.conf` — Ctrl-a prefix
- `zshrc` — Oh My Zsh + robbyrussell theme + git, zsh-autosuggestions, zsh-syntax-highlighting
- `vim/autoload/plug.vim` — vim-plug bootstrap (everything else downloads at install)
