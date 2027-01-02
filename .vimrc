" mizoc/dotfiles — Vim
set nocompatible
set encoding=utf-8
scriptencoding utf-8
let mapleader = "\<Space>"

" Plugins: add Plug declarations here, then run :PlugInstall.
if !empty(globpath(&runtimepath, 'autoload/plug.vim'))
  call plug#begin('~/.vim/plugged')
  Plug 'sjl/badwolf'
  Plug 'prabirshrestha/vim-lsp'
  Plug 'mattn/vim-lsp-settings'
  Plug 'prabirshrestha/asyncomplete.vim'
  Plug 'prabirshrestha/asyncomplete-lsp.vim'
  Plug 'tpope/vim-commentary'
  Plug 'psf/black', { 'branch': 'stable' }
  call plug#end()
endif

" Completion: choose one popup per buffer.
let g:asyncomplete_auto_completeopt = 0
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_enable_for_all = 0
let g:lsp_settings_filetype_python = ['pylsp']
set completeopt=menuone,noinsert,noselect
if exists('+autocomplete')
  set autocomplete
endif
if exists('+autocompletedelay')
  set autocompletedelay=100
endif

" Use LSP completion where available; otherwise use native autocomplete.
function! s:configure_completion() abort
  let l:use_lsp = 0
  if exists('g:asyncomplete_loaded') && exists('*lsp#get_allowed_servers')
    for l:server in lsp#get_allowed_servers()
      if lsp#is_server_running(l:server)
        let l:capabilities = lsp#get_server_capabilities(l:server)
        if has_key(l:capabilities, 'completionProvider')
          let l:use_lsp = 1
          break
        endif
      endif
    endfor
    if l:use_lsp
      call asyncomplete#enable_for_buffer()
    else
      call asyncomplete#disable_for_buffer()
    endif
  endif
  if exists('+autocomplete')
    if l:use_lsp
      setlocal noautocomplete
    else
      setlocal autocomplete
    endif
  endif
endfunction

augroup mizoc_completion
  autocmd!
  autocmd BufEnter,FileType * call s:configure_completion()
  autocmd User lsp_buffer_enabled,lsp_server_exit call s:configure_completion()
augroup END

" LSP navigation (only in buffers enabled by vim-lsp).
function! s:configure_lsp_keys() abort
  nmap <buffer> <silent> gd <Plug>(lsp-definition)
  nmap <buffer> <silent> gr <Plug>(lsp-references)
  nmap <buffer> <silent> K <Plug>(lsp-hover)
  nmap <buffer> <silent> <leader>rn <Plug>(lsp-rename)
endfunction

augroup mizoc_lsp_keys
  autocmd!
  autocmd User lsp_buffer_enabled call s:configure_lsp_keys()
augroup END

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
set scrolloff=5 sidescrolloff=5
set splitbelow splitright breakindent
set laststatus=2 showcmd showmatch
set ambiwidth=double
set list listchars=tab:▸-
set visualbell

" Editing and search
set backspace=indent,eol,start
set fileencodings=ucs-bom,utf-8,euc-jp,cp932
set fileformats=unix,dos,mac
set autoread hidden nobackup confirm
set expandtab tabstop=2 shiftwidth=2 softtabstop=2
set smartindent
set wildmenu wildmode=full
set history=1000
set ignorecase smartcase incsearch hlsearch wrapscan
if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case
  set grepformat=%f:%l:%c:%m
endif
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

" Format Python files before writing them.
augroup mizoc_black
  autocmd!
  autocmd BufWritePre *.py,*.pyi if exists(':Black') == 2 && has('python3') | Black | endif
augroup END

" Key bindings
inoremap jj <Esc>
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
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

" Machine-specific settings (not tracked)
if filereadable(expand('~/.vimrc.local'))
  source ~/.vimrc.local
endif
