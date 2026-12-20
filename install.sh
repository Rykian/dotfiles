#!/usr/bin/env bash
# Fresh Mac: git clone https://github.com/Rykian/dotfiles ~/git/dotfiles && ~/git/dotfiles/install.sh
# Safe to re-run: it only does what is missing.
set -euo pipefail
cd "$(dirname "$0")"
DOTFILES=$PWD

if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file="$DOTFILES/Brewfile"

# link <repo path> <target>: an existing file is kept as <target>.backup-<timestamp>
link() {
  local src=$DOTFILES/$1 dst=$2
  if [ "$(readlink "$dst")" = "$src" ]; then return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then mv "$dst" "$dst.backup-$(date +%s)"; fi
  ln -s "$src" "$dst"
}
mkdir -p ~/.config/fish
link fish/conf.d ~/.config/fish/conf.d
link fish/config.fish ~/.config/fish/config.fish
link fish/fish_plugins ~/.config/fish/fish_plugins

# fish_plugins installs the theme from this local checkout of the fork
if [ ! -d ~/git/theme-bobthefish ]; then
  git clone -b features/asdf-and-mise-support https://github.com/Rykian/theme-bobthefish ~/git/theme-bobthefish
fi

fish -c 'functions -q fisher
  or curl -fsSL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
  fisher update'

FISH=/opt/homebrew/bin/fish
grep -qx "$FISH" /etc/shells || echo "$FISH" | sudo tee -a /etc/shells >/dev/null
if [ "$(dscl . -read "/Users/$USER" UserShell | awk '{print $2}')" != "$FISH" ]; then
  chsh -s "$FISH"
fi
