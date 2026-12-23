# Dotfiles

My personal dotfiles for development on macos.

### Link

```sh
ln -f ~/dotfiles/.zshrc ~/.zshrc
ln -s ~/dotfiles/nvim ~/.config
ln -f ~/dotfiles/claude/settings.json ~/.claude/settings.json
ln -f ~/dotfiles/claude/CLAUDE.md ~/.claude/CLAUDE.md
ln -f ~/dotfiles/ghostty-config ~/Library/Application\ Support/com.mitchellh.ghostty/config
ln -f ~/dotfiles/worktrunk.toml ~/.config/worktrunk/config.toml
```

### Install Deps

```sh
# ohmyzsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# terminal and tooling
brew install --cask ghostty font-sauce-code-pro-nerd-font docker-desktop
brew install git gh fzf jq fnm worktrunk granted

# node
fnm install --lts

# go
brew install go

# editor
brew install neovim ripgrep fd tree-sitter-cli lua-language-server imagemagick mermaid-cli
xcode-select --install

# lsp
npm i -g typescript typescript-language-server vscode-langservers-extracted oxlint pyright
go install golang.org/x/tools/gopls@latest

# formatters
brew install stylua sql-formatter pipx
npm i -g oxfmt @fsouza/prettierd prettier
pipx install mypy
```
