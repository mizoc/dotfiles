#!/bin/sh
set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
backup=''
tmp=''
trap '[ -z "$tmp" ] || rm -f -- "$tmp"' EXIT
trap 'exit 1' HUP INT TERM

for cmd in git curl vim zsh; do
  command -v "$cmd" >/dev/null 2>&1 || {
    printf 'Missing dependency: %s\n' "$cmd" >&2
    exit 1
  }
done

# Install vim-plug only if it is not already present.
plug="$HOME/.vim/autoload/plug.vim"
if [ ! -f "$plug" ]; then
  mkdir -p -- "$(dirname -- "$plug")"
  tmp=$(mktemp "$(dirname -- "$plug")/plug.XXXXXXXX")
  curl -fLsS --retry 2 -o "$tmp" \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  mv -- "$tmp" "$plug"
  tmp=''
fi

# Back up existing files (including symlinks) before replacing them.
for name in .vimrc .zshrc; do
  src="$repo/$name"
  dst="$HOME/$name"
  [ -f "$src" ] || { printf 'Missing file: %s\n' "$src" >&2; exit 1; }
  if [ "$src" = "$dst" ] || { [ -L "$dst" ] && [ "$(readlink -f -- "$dst")" = "$src" ]; }; then
    continue
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    [ -n "$backup" ] || backup=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
    mv -- "$dst" "$backup/$name"
    printf 'Backed up %s to %s\n' "$dst" "$backup"
  fi
  ln -s -- "$src" "$dst"
done

# Install configured Vim plugins, including Badwolf.
vim -Nu "$repo/.vimrc" -i NONE -n -es '+PlugInstall --sync' '+qall!'
if [ ! -f "$HOME/.vim/plugged/badwolf/colors/badwolf.vim" ]; then
  printf 'Badwolf installation failed. Run :PlugInstall in Vim.\n' >&2
  exit 1
fi
printf 'Installed. Start zsh to use the new configuration.\n'
