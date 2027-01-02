# mizoc/dotfiles — Zsh

# Environment
export EDITOR=vim
export VISUAL=vim
export LESS=-R
typeset -U path PATH
path=("$HOME/.local/bin" "$HOME/bin" $path)

# Shell behavior and completion
setopt auto_cd auto_pushd pushd_ignore_dups interactive_comments extended_glob
autoload -Uz compinit add-zsh-hook
compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*:default' list-colors di=4 ex=33 '=*.cpp=35' '=*.py=34' '=*.rb=31' '=*.sh=32'
zmodload zsh/complist

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=99999
SAVEHIST=99999
setopt share_history hist_ignore_all_dups hist_ignore_space extended_history

# Vi mode
bindkey -v
bindkey -M viins 'jj' vi-cmd-mode
bindkey -M viins '^R' history-incremental-search-backward
bindkey -M viins '^K' up-history
bindkey -M viins '^J' down-history
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^[[3~' delete-char
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char

# Everyday aliases
alias vz='vim ~/.zshrc'
alias vv='vim ~/.vimrc'
alias vzo='vim ~/.zsh_ownrc'
alias sz='source ~/.zshrc'
alias ls='ls -FX --color=auto'
alias l='ls -FXSlth --color=auto'
alias la='ls -FSXlha --color=auto'
alias ll='ls -FSXlh --color=auto'
alias lsc='du -sh'
alias du='du -h'
alias grep='grep --color=auto'
alias gs='git status -sb'
alias ga='git add .'
alias gp='git push'
alias gc='git commit'
alias gd='git diff'
alias gl='git log --graph --stat'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Prompt: same username/host/path, SSH marker and Git status colors.
PROMPT='%(?.%F{green}.%F{red})%n%f@%F{blue}%m%f %~
%# '

_dotfiles_git_prompt() {
  local porcelain branch line xy ahead gitdir flags='' color=blue
  local MATCH MBEGIN MEND match mbegin mend
  local -i untracked=0 unstaged=0 staged=0
  porcelain=$(command git status --porcelain=v1 --branch 2>/dev/null) || return 0
  if ! branch=$(command git symbolic-ref --quiet --short HEAD 2>/dev/null); then
    gitdir=$(command git rev-parse --absolute-git-dir 2>/dev/null) || return 0
    if [[ -d "$gitdir/rebase-merge" || -d "$gitdir/rebase-apply" ]]; then
      print -r -- '%F{red}!(no branch)%f'
      return 0
    fi
    branch=$(command git rev-parse --short HEAD 2>/dev/null) || return 0
  fi
  branch=${branch//\%/%%}

  for line in "${(@f)porcelain}"; do
    if [[ $line == '## '* ]]; then
      if [[ $line =~ 'ahead ([0-9]+)' ]]; then
        ahead=$match[1]
      fi
      continue
    fi
    xy=${line[1,2]}
    if [[ $xy == '??' ]]; then
      untracked=1
    else
      [[ ${xy[1]} != ' ' ]] && staged=1
      [[ ${xy[2]} != ' ' ]] && unstaged=1
    fi
  done

  [[ -n $ahead ]] && flags+="%F{yellow}^${ahead}%f"
  if (( untracked )); then flags+='%F{cyan}?%f'; color=cyan; fi
  if (( unstaged )); then flags+='%F{red}+%f'; color=red; fi
  if (( staged )); then flags+='%F{yellow}!%f'; color=yellow; fi
  print -r -- "${flags}%F{${color}}[${branch}]%f"
}

_dotfiles_precmd() {
  local ssh=''
  [[ -n $SSH_CONNECTION || -n $SSH_TTY ]] && ssh='%F{blue}[SSH]%f'
  RPROMPT="${ssh}$(_dotfiles_git_prompt)"
}
add-zsh-hook precmd _dotfiles_precmd

# Fuzzy history, file and directory selection (optional).
if (( $+commands[fzf] )); then
  if _fzf_init=$(command fzf --zsh 2>/dev/null); then
    eval "$_fzf_init"
  else
    # Older distro packages ship separate integration scripts.
    for _fzf_dir in /usr/share/doc/fzf/examples /usr/share/fzf; do
      if [[ -r "$_fzf_dir/key-bindings.zsh" ]]; then
        [[ -r "$_fzf_dir/completion.zsh" ]] && source "$_fzf_dir/completion.zsh"
        source "$_fzf_dir/key-bindings.zsh"
        break
      fi
    done
  fi
  unset _fzf_init _fzf_dir
fi

# Machine-specific settings (not tracked)
[[ -r "$HOME/.zsh_ownrc" ]] && source "$HOME/.zsh_ownrc"

# History-based suggestions; Ctrl+O accepts the current suggestion.
ZSH_AUTOSUGGEST_STRATEGY=(history)
for _suggest in \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
  "${XDG_DATA_HOME:-$HOME/.local/share}/zsh-autosuggestions/zsh-autosuggestions.zsh"; do
  if [[ -r $_suggest ]]; then
    source "$_suggest"
    bindkey -M viins '^O' autosuggest-accept
    break
  fi
done
unset _suggest

# Syntax highlighting must be sourced after widgets and key bindings.
for _highlight in \
  /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
  "${XDG_DATA_HOME:-$HOME/.local/share}/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"; do
  if [[ -r $_highlight ]]; then
    source "$_highlight"
    break
  fi
done
unset _highlight
