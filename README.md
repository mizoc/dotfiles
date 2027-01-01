# dotfiles

My Vim and Zsh configuration for Linux.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/mizoc/dotfiles/master/install.sh | sh -s -- --bootstrap
```

Requires curl. On Debian/Ubuntu, installs missing packages with sudo, clones to
`~/.dotfiles`, installs Vim plugins, and backs up existing configuration files.
On other distributions, install Git, Vim, Zsh, zsh-autosuggestions,
zsh-syntax-highlighting, and Python 3 with venv beforehand.

Set Zsh as your login shell (optional):

```sh
chsh -s "$(command -v zsh)"
```

## Update

```sh
cd ~/.dotfiles && git pull --ff-only && ./install.sh --packages
```

## Customize

- Vim: add a `Plug 'owner/repo'` line to `.vimrc`, then run `:PlugInstall`.
- Zsh: accept history suggestions with Ctrl+O. Put local settings in `~/.zsh_ownrc`.

## License

MIT
