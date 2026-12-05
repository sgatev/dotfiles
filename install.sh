#!/usr/bin/env bash

set -e

DOTFILES="$(cd $(dirname $0) && pwd)"

# https://brew.sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# The installer above only prints this; it does not touch the PATH of the shell
# running it, and /opt/homebrew/bin is not on the system default PATH.
eval "$(/opt/homebrew/bin/brew shellenv)"

function brew_install {
  brew install --quiet $1
}

function git_install {
  git -C $2 pull --quiet || git clone --quiet $1 $2
}

mkdir -p ~/.config && ln -f -s $DOTFILES/config/bin ~/.config/
# https://github.com/miskiewiczm/foxberry, the light theme of `theme`, which
# Ghostty, bat and Neovim read from here.
git_install https://github.com/miskiewiczm/foxberry ~/.local/share/foxberry
[ -e ~/.local/state/dotfiles/theme ] || $DOTFILES/config/bin/theme dark

# https://ghostty.org
brew_install ghostty
mkdir -p ~/.config && ln -f -s $DOTFILES/config/ghostty ~/.config/
git_install https://github.com/sahaj-b/ghostty-cursor-shaders ~/.config/ghostty/shaders

# Rex
mkdir -p ~/.config && ln -f -s $DOTFILES/config/rex ~/.config/

# bash ≥ 4.2 needed for https://github.com/gs/tmux-agent-status
brew_install bash

# http://tmux.github.io
brew_install tmux
mkdir -p ~/.config && ln -f -s $DOTFILES/config/tmux ~/.config/
git_install https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
/bin/bash ~/.config/tmux/plugins/tpm/scripts/install_plugins.sh

# https://zsh.org
brew_install zsh
brew_install zsh-autosuggestions
brew_install zsh-syntax-highlighting
ln -f -s $DOTFILES/zshenv ~/.zshenv
mkdir -p ~/.config && ln -f -s $DOTFILES/config/zsh ~/.config/
git_install https://github.com/Aloxaf/fzf-tab ~/.config/zsh/plugins/fzf-tab

# https://www.nerdfonts.com
brew_install font-fira-code-nerd-font

# https://neovim.io
brew_install neovim
brew_install tree-sitter-cli
mkdir -p ~/.config && ln -f -s $DOTFILES/config/nvim ~/.config/
nvim --headless -c 'qa!'

# https://github.com/junegunn/fzf
brew_install fzf
$(brew --prefix)/opt/fzf/install --all --no-bash --no-fish >/dev/null

# https://claude.com/product/claude-code
brew_install claude-code

# https://github.com/sharkdp/bat
brew_install bat
mkdir -p ~/.config/bat/themes && ln -f -s -n ~/.local/share/foxberry/themes/bat ~/.config/bat/themes/foxberry
bat cache --build >/dev/null

# https://bazel.build
brew_install bazelisk
brew tap bazelbuild/tap
brew trust --formula bazelbuild/tap/ibazel
brew_install bazelbuild/tap/ibazel
brew_install buildifier

# http://golang.org
brew_install go
brew_install gopls

# https://lean-lang.org
brew_install elan-init
elan default stable

# http://rust-lang.org
brew_install rustup
rustup default stable
brew_install rust-analyzer

# https://ziglang.org
brew_install zig
brew_install zls

# https://git-scm.com
mkdir -p ~/.config && ln -f -s $DOTFILES/config/git ~/.config/

# https://github.com/Wilfred/difftastic
brew_install difftastic

# https://github.com/fabianishere/pam_reattach
brew_install pam-reattach

# https://github.com/BurntSushi/ripgrep
brew_install ripgrep

# https://github.com/sharkdp/fd
brew_install fd

# https://clang.llvm.org/docs/ClangFormat.html
brew_install clang-format

# https://github.com/tldr-pages/tldr
brew_install tlrc

# https://luals.github.io
brew_install lua-language-server

# https://github.com/bash-lsp/bash-language-server
brew_install bash-language-server

# https://github.com/mvdan/sh#shfmt
brew_install shfmt
