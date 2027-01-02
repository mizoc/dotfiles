# dotfiles

My Vim and Zsh configuration for Linux.

## Install

```sh
curl -fsSL https://raw.githubusercontent.com/mizoc/dotfiles/master/install.sh | sh -s -- --bootstrap
```

Requires curl. On Debian/Ubuntu, installs missing packages with sudo, clones to
`~/.dotfiles`, installs Vim plugins, and backs up existing configuration files.
On other distributions, install Git, Vim (with Python 3.11+ support), Zsh,
zsh-autosuggestions, zsh-syntax-highlighting, Python 3 with venv, and `pylsp`
beforehand. Debian/Ubuntu use `vim-nox` and `python3-pylsp`.
Install `fzf` and `ripgrep` for optional fuzzy selection and fast text search.

Set Zsh as your login shell (optional):

```sh
chsh -s "$(command -v zsh)"
```

## Update

```sh
cd ~/.dotfiles && git pull --ff-only && ./install.sh --packages
```

## Customize

- Vim: automatic LSP completion in supported buffers; native autocomplete elsewhere on recent Vim (older Vim uses manual completion).
- Tab/Shift-Tab select popup candidates (`Ctrl+N`/`Ctrl+P` for manual completion), `gcc` to toggle line comments, `gc` for a selection, and automatic Black formatting on save for Python files (`:Black` to format manually; sets up its own virtualenv on first use).
- Python LSP: `:LspStatus` to check the connection; `:LspInstallServer pylsp` if needed.
- LSP: `gd` go to definition, `gr` find references, `K` show documentation, and `Space rn` rename.
- Vim: `:grep pattern` uses ripgrep when available; `:copen` opens the results.
- Add Vim plugins with `Plug 'owner/repo'` in `.vimrc`, then run `:PlugInstall`.
- Zsh: Ctrl+O accepts history suggestions; fzf adds Ctrl+R (history), Ctrl+T (files), and Alt+C (change directory). Without fzf integration, Ctrl+R uses Zsh's native history search.
- Local settings: `~/.vimrc.local` and `~/.zsh_ownrc` (not tracked).

## License

MIT
