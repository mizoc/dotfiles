#!/bin/bash
#Author:mizoc
#Licence:MIT

#DL
cd ~/.dotfiles
set -u
export LANG=C
export LC_ALL=C
CURRENT_PATH=~/.dotfiles

#show msg
clear
cat <<END
      __      __  _____ __
  ____/ /___  / /_/ __(_) /__  _____
 / __  / __ \/ __/ /_/ / / _ \/ ___/
/ /_/ / /_/ / /_/ __/ / /  __(__  )
\__,_/\____/\__/_/ /_/_/\___/____/
END

#mkdirs
mkdir -p $HOME/src/github.com
mkdir -p $HOME/tmp

#link dotfiles
cd $CURRENT_PATH
./update.sh

#if has any package manager, install my favorit pkgs
which test 'apt' >/dev/null 2>&1
if test $? -eq 0; then
  sh $CURRENT_PATH/myapt.sh
fi

#install python pkgs
sudo python3 -m pip install --upgrade pip
sudo pip install -r $CURRENT_PATH/python-pkgs.txt

#vim-plug
echo "Downloading vim-plug..."
curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim && echo 'done'

#zinit
echo "Downloading zinit..."
bash -c "$(curl --fail --show-error --silent --location https://raw.githubusercontent.com/zdharma-continuum/zinit/HEAD/scripts/install.sh)"

#font
echo "Downloading fonts for vim..."
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts && curl -fLo "Droid Sans Mono for Powerline Nerd Font Complete.otf" https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/DroidSansMono/complete/Droid%20Sans%20Mono%20Nerd%20Font%20Complete.otf && echo 'done'
cd

#git setting
git config --global core.pager "more"      #エスケープコード認識
git config --global core.quotepath "false" #日本語文字化け対策
git config --glob alias.tree 'log --graph --pretty=format:"%x09%C(auto) %h %Cgreen %ar %Creset%x09by \"%C(cyan ul)%an%Creset\" %x09%C(auto)%s %d"'
git config --global pretty.medium-reverse "format:%C(red reverse)%d%Creset%C(white reverse) %h% Creset %C(green reverse) %an %Creset %C(cyan)%ar%Creset%n%C(white bold)%w(80)%s%Creset%n%n%w(80,2,2)%b"
git config --global alias.tags "tag -l"
git config --global alias.branches 'branch -a'
git config --global alias.cm 'commit'
git config --global alias.st 'status -sb'
git config --global commit.template ~/.commit_template


#DL vim
sudo apt remove vim
[ -f ~/src/vim ] || git clone https://github.com/vim/vim ~/src/github.com/vim/vim
cd ~/src/github.com/vim/vim
./configure --prefix=/usr/local  --with-features=huge  --enable-multibyte  --enable-perlinterp  --enable-terminal  --enable-python3interp  --enable-rubyinterp  --enable-luainterp  --with-luajit  --enable-fail-if-missing --enable-gui=gtk2
make -j4 && sudo make install
cd $CURRENT_PATH

#neovim link setting files with vim
mkdir -p $HOME/.config
ln -s $HOME/.vim $HOME/.config/nvim
ln -s $HOME/.vimrc $HOME/.config/nvim/init.vim

#Last msg
echo OK, installed.
test -n $ZSH_VERSION && exec `which zsh`
