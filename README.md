# my dotfiles
[![MIT License](http://img.shields.io/badge/license-MIT-blue.svg?style=flat)](LICENSE)

## Installtion
First of all, install zsh, curl, git.

automatically:
```bash
$bash -c "$(curl -L raw.github.com/mizoc/dotfiles/master/install.sh)"
```

manually:
```bash
$git clone https://github.com/mizoc/dotfiles ~/.dotfiles
$cd $_
$make
```

## Update
```bash
$dot update
```

## Check
check whether my favorite apps are installed.
```bash
$dot check
✔  conky 1.10.8 compiled Tue May 15 07:41:03 UTC 2018 for Linux 4.9.0-6-amd64 x86_64
✔  gh version 1.4.0 (2020-12-15)
✔  mpv 0.29.1 Copyright © 2000-2018 mpv/MPlayer/mplayer2 projects
✔  fzf 0.17.5
✔  gem 2.7.6.2
✔  git version 2.20.1
✔  Mozilla Firefox 83.0
✔  zsh 5.7.1 (x86_64-debian-linux-gnu)
✔  alacritty 0.6.0-dev (ec42b42)
✔  Vagrant 2.2.3
✔  black, version 20.8b1
✔  terminator 1.91
✔  ruby 2.5.5p157 (2019-03-15 revision 67260) [x86_64-linux-gnu]
✔  pip 20.3.3 from /usr/local/lib/python2.7/dist-packages/pip (python 2.7)
✔  Python 3.7.3
✔  go version go1.15.3 linux/amd64
✔  python
✔  vim
✔  curl
✔  wget
✔  ssh
✔  peco
✔  gcc
✔  g++
✔  rofi
✔  simplenote
✔  ffmpeg
✔  skypeforlinux
✔  discord
✔  slack
```

## Uninstalltion
```bash
$dot uninstall
```

## Other functions
move ~/.dotfiles
```bash
$dot
```
move previous directory
```bash
$dot back
```

## Licence
[MIT](https://github.com/mizoc/dotfiles/blob/master/LICENSE)

## Author
[mizoc](https://github.com/mizoc)
