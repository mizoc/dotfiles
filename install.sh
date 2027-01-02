#!/bin/sh
set -eu

install_packages() {
  if ! command -v apt-get >/dev/null 2>&1 || ! command -v dpkg-query >/dev/null 2>&1; then
    return
  fi
  missing=''
  for pkg in git curl vim-nox zsh zsh-autosuggestions zsh-syntax-highlighting python3 python3-venv python3-pylsp fzf ripgrep; do
    if [ "$(dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null || true)" != 'install ok installed' ]; then
      missing="$missing $pkg"
    fi
  done
  if [ -n "$missing" ]; then
    if [ "$(id -u)" -eq 0 ]; then
      apt-get update
      apt-get install -y $missing
    else
      sudo apt-get update
      sudo apt-get install -y $missing
    fi
  fi
}

main() {
  if [ "${1:-}" = '--bootstrap' ]; then
    target="$HOME/.dotfiles"
    if [ -e "$target" ] || [ -L "$target" ]; then
      printf '%s already exists. Update your existing checkout instead.\n' "$target" >&2
      exit 1
    fi
    install_packages
    git clone https://github.com/mizoc/dotfiles.git "$target"
    exec sh "$target/install.sh"
  fi

  repo=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
  for name in .vimrc .zshrc; do
    [ -f "$repo/$name" ] || { printf 'Missing file: %s/%s\n' "$repo" "$name" >&2; exit 1; }
  done

  # Opt-in package installation for an existing checkout.
  if [ "${1:-}" = '--packages' ]; then
    install_packages
  elif [ "$#" -ne 0 ]; then
    printf 'Usage: %s [--packages]\n' "$0" >&2
    exit 1
  fi

  for cmd in git curl vim zsh; do
    command -v "$cmd" >/dev/null 2>&1 || {
      printf 'Missing dependency: %s (see README)\n' "$cmd" >&2
      exit 1
    }
  done

  backup=''
  tmp=''
  trap '[ -z "$tmp" ] || rm -f -- "$tmp"' EXIT
  trap 'exit 1' HUP INT TERM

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

  # Install configured Vim plugins.
  vim -Nu "$repo/.vimrc" -i NONE -n -es '+PlugInstall --sync' \
    '+if !empty(filter(copy(g:plugs), "!isdirectory(v:val.dir)")) | cquit | endif' '+qall!'
  if [ ! -f "$HOME/.vim/plugged/badwolf/colors/badwolf.vim" ]; then
    printf 'Badwolf installation failed. Run :PlugInstall in Vim.\n' >&2
    exit 1
  fi
  if ! vim --version | grep -Eq '\+python3(/dyn)?([[:space:]]|$)'; then
    printf 'Black requires Vim with Python 3.11+ support (e.g. vim-nox).\n' >&2
  fi
  printf 'Installed. Start zsh to use the new configuration.\n'
}

main "$@"
