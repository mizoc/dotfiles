# dotfiles

Minimal personal Vim and Zsh configuration for Linux.

- Vim: Badwolf, vim-plug, familiar key bindings, and built-in completion.
- Zsh: Vi mode, native completion, history, Git/SSH prompt, and syntax highlighting.
- Python is installed through the system package manager; project packages belong in a virtual environment.

## Installation

On Debian/Ubuntu:

```sh
sudo apt install git curl vim zsh zsh-syntax-highlighting python3 python3-venv
git clone https://github.com/mizoc/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

On other distributions, install the equivalent packages using your package manager.
The installer creates symlinks for `~/.vimrc` and `~/.zshrc`, backs up existing
configurations in `~/.dotfiles-backup.*`, and installs vim-plug and Badwolf.
It does not require sudo, compile Vim, or modify global Git settings.
If syntax highlighting is not installed, Zsh still starts normally.

To make Zsh the login shell, if desired:

```sh
chsh -s "$(command -v zsh)"
```

Log out and back in, or run `exec zsh` to try the configuration now.

## Update

```sh
cd ~/.dotfiles
git pull --ff-only
```

The linked files are updated automatically. Start a new Zsh session and
restart Vim to load changes. After updating from the previous dotfiles layout,
run `./install.sh` once. Old links to deleted files and previously installed
packages/plugins are not removed automatically.

## Plugins

To add a Vim plugin, insert a `Plug 'owner/repository'` line in the plugin
section of `.vimrc` and run `:PlugInstall` in Vim. Use `:PlugUpdate` to update
installed plugins and `:PlugClean` (after reviewing its list) to remove unused
plugins.

Zsh uses the distro's `zsh-syntax-highlighting` package rather than a plugin
manager. Machine-specific settings can be placed in `~/.zsh_ownrc`.

## License

MIT
