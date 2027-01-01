" mizoc/dotfiles — Vim
set nocompatible
set encoding=utf-8
scriptencoding utf-8

" Plugins: add Plug declarations here, then run :PlugInstall.
if !empty(globpath(&runtimepath, 'autoload/plug.vim'))
  call plug#begin('~/.vim/plugged')
  Plug 'sjl/badwolf'
  Plug 'ervandew/supertab'
  Plug 'prabirshrestha/vim-lsp'
  Plug 'mattn/vim-lsp-settings'
  Plug 'prabirshrestha/asyncomplete.vim'
  Plug 'prabirshrestha/asyncomplete-lsp.vim'
  Plug 'tpope/vim-commentary'
  Plug 'psf/black', { 'branch': 'stable' }
  call plug#end()
endif

" Completion: SuperTab owns Tab/Shift-Tab; asyncomplete opens the popup.
let g:SuperTabDefaultCompletionType = '<c-n>'
let g:asyncomplete_auto_completeopt = 0
set completeopt=menuone,noinsert,noselect
if exists('+autocomplete')
  set noautocomplete
endif
let g:lsp_settings_filetype_python = ['pylsp']

" Appearance
syntax enable
filetype plugin indent on
set background=dark
try
  colorscheme badwolf
catch /^Vim\%((\a\+)\)\=:E185/
  colorscheme default
endtry
set number relativenumber cursorline
set laststatus=2 showcmd showmatch
set ambiwidth=double
set list listchars=tab:▸-
set visualbell

" Editing and search
set backspace=indent,eol,start
set fileencodings=ucs-bom,utf-8,euc-jp,cp932
set fileformats=unix,dos,mac
set autoread hidden nobackup
set expandtab tabstop=2 shiftwidth=2 softtabstop=2
set smartindent
set wildmenu wildmode=full
set history=1000
set ignorecase smartcase incsearch hlsearch wrapscan
set foldmethod=indent foldlevelstart=99
if has('persistent_undo')
  let s:undo_dir = expand('~/.vim/undodir')
  if !isdirectory(s:undo_dir)
    call mkdir(s:undo_dir, 'p', 0700)
  endif
  let &undodir = s:undo_dir
  set undofile
endif

augroup mizoc_filetypes
  autocmd!
  autocmd FileType python,ruby setlocal tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType c,cpp setlocal cindent
  autocmd FileType * setlocal formatoptions-=ro
augroup END

" Key bindings
let mapleader = "\<Space>"
inoremap jj <Esc>
nnoremap j gj
nnoremap k gk
nnoremap <silent> <Esc><Esc> :nohlsearch<CR><Esc>
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>i gg=G
nnoremap <leader>j <C-w><C-w>
nnoremap <leader>o :split<CR>
nnoremap <leader>e :vsplit<CR>
nnoremap <leader>s :%s/
nnoremap <leader>t :Lexplore<CR>
nnoremap <leader>h q:
nnoremap <C-e> :Lexplore<CR>
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <F5> :!python3 %:S
nnoremap <F10> :source %<CR>
