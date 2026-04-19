#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"
cd "$DOTFILES"

link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$2"
    if [[ ! -e "$src" ]]; then
        echo "skip: $src does not exist"
        return
    fi
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" && ! -L "$dst" ]]; then
        mv "$dst" "$dst.backup.$(date +%s)"
        echo "backed up existing $dst"
    fi
    ln -sfn "$src" "$dst"
    echo "linked $dst -> $src"
}

echo "==> Linking dotfiles"
link vimrc      .vimrc
link tmux.conf  .tmux.conf
link zshrc      .zshrc

mkdir -p "$HOME/.vim/autoload"
ln -sfn "$DOTFILES/vim/autoload/plug.vim" "$HOME/.vim/autoload/plug.vim"
echo "linked $HOME/.vim/autoload/plug.vim"

echo
echo "==> Installing Oh My Zsh if missing"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
else
    echo "already installed"
fi

echo
echo "==> Installing custom zsh plugins"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions \
        "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting \
        "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

echo
echo "==> Installing vim plugins via vim-plug"
if command -v vim >/dev/null 2>&1; then
    vim +PlugInstall +qall
else
    echo "vim not installed yet; run 'vim +PlugInstall +qall' after installing vim"
fi

echo
echo "==> Installing coc extensions"
if command -v vim >/dev/null 2>&1 && command -v node >/dev/null 2>&1; then
    vim +'CocInstall -sync coc-clangd coc-json' +qall
else
    echo "vim or node not installed yet; run the CocInstall step manually later"
fi

echo
echo "==> Done."
echo "To switch shell to zsh: sudo chsh -s \$(which zsh) \$USER"
echo "Then log out and back in."
