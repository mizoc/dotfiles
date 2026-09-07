" The vimrc of mizoc
" Author:mizoc
" Repository:https://github.com/mizoc/dotfiles
" License:MIT
"
"---------------Setting of Plugin--------------------
call plug#begin('~/.vim/plugged')
" insert html close tag automatically
Plug 'alvan/vim-closetag'

"tag
" Plug 'ludovicchabant/vim-gutentags'

"python formatter
Plug 'psf/black'

"font(icon)
Plug 'ryanoasis/vim-devicons'

"highlight space
Plug 'ntpeters/vim-better-whitespace'

"minimap
Plug 'severin-lemaignan/vim-minimap'

"preview markdown
Plug 'kannokanno/previm'
Plug 'tyru/open-browser.vim'
Plug 'skanehira/preview-markdown.vim'

"complete markdown
Plug 'gabrielelana/vim-markdown'

"tab complement
Plug 'ervandew/supertab'

":ansiEsc for showing ANSI color
Plug 'vim-scripts/AnsiEsc.vim'

"automatically insert 'end' of ruby
Plug 'tpope/vim-endwise'

"enable dot repeat
Plug 'tpope/vim-repeat'

"show preview of substitute
Plug 'osyo-manga/vim-over'

"tree
Plug 'scrooloose/nerdtree'

"correct literary mistakes
Plug 'w0rp/ale'

"table
Plug 'dhruvasagar/vim-table-mode'

"git
Plug 'airblade/vim-gitgutter'

"show Gdiff
Plug 'tpope/vim-fugitive'

"translate
Plug 'skanehira/translate.vim'

"surround
Plug 'tpope/vim-surround'

"yank
Plug 'vim-scripts/YankRing.vim'

"show func,class name
Plug 'Shougo/unite-outline'

"run
Plug 'thinca/vim-quickrun'

"snippet
" Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'

"Complete
" let g:plug_timeout = 300 "It takes a while to compile YouCompleteMe
" Plug 'ycm-core/YouCompleteMe', {'do': './install.py'} "Need cmake, llvm

"autocomplete parenthesis
Plug 'kana/vim-smartinput'

"comment out  by gcc,gc
Plug 'tomtom/tcomment_vim'
Plug 'scrooloose/nerdcommenter'

"move block easily
Plug 't9md/vim-textmanip'

"python coding check(pep8)
Plug 'hynek/vim-python-pep8-indent'

"move by indent
Plug 'tweekmonster/braceless.vim'

"airline thema
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'ryanoasis/vim-devicons'

"python
Plug 'davidhalter/jedi-vim'

"useful vim cmd mapping
Plug 'tpope/vim-unimpaired'

"selector  Ctrl-p
Plug 'ctrlpvim/ctrlp.vim'
Plug 'tacahiroy/ctrlp-funky'
Plug 'suy/vim-ctrlp-commandline'

Plug 'hrsh7th/vim-vsnip'
Plug 'hrsh7th/vim-vsnip-integ'

"template :template main
Plug 'mattn/vim-sonictemplate'

"colorscheme
Plug 'flazz/vim-colorschemes'
Plug 'ujihisa/unite-colorscheme'

call plug#end()

set fenc=utf-8
set encoding=utf-8
scriptencoding utf-8
set fileencodings=utf-8,ucs-boms,euc-jp,cp932 "Left side has priority
set fileformats=unix,dos,mac "Left side has priority
set ambiwidth=double " □や○文字が崩れる問題を解決
set nocompatible "Disable compatibility with vi (enable arrow keys in insert mode)
set backspace=indent,eol,start "Can delete '^ ', '\n', and normal use
set nobackup
set noswapfile
set autoread "automatically reload the file when changed by other process
set hidden "Can open other files when editing the buffer
set showcmd "Show command in status bar
set formatoptions-=ro "Disable comment out after pressing enter
set hidden "Do not close buffer so that the history of undo is restored"
set showmatch "Highlight the pair of signs"
syntax enable "Enable theme
" colorscheme molokai
colorscheme badwolf
set number
set relativenumber
set cursorline "Stress current horizontal line
" set cursorcolumn "Stress current vertical line
" set virtualedit=onemore "Can move cursor one char after the last char in a line.
set smartindent
set visualbell "Visualize the beep
set laststatus=2 "Always show status line
" 折り返し時に表示行単位での移動できるようにする
nnoremap j gj
nnoremap k gk
set list listchars=tab:\▸\- "Express tab as ▸-
set expandtab "Change tab as space
set tabstop=2
set shiftwidth=2
"Complete commands by tab key
set wildmenu
set wildmode=full
set history=1000
set ignorecase "Ignore cases when the query is lower case
set smartcase "Distinct cases when the query is upper case
set incsearch "Hit sequentially
set wrapscan "Scan not only below but above
set hlsearch "Highlight result of search
set foldmethod=indent "Fold by indent (za, zR, zM...)
autocmd BufRead * normal zR

autocmd BufEnter *.rb,*.py set tabstop=4
autocmd BufEnter *.py,*.rb set tabstop=4
" autocmd BufEnter *.sh,*.go,*.cpp,*.c set shiftwidth=2
" autocmd BufEnter *.sh,*.go,*.cpp,*.c set shiftwidth=2
autocmd BufEnter *.cpp,*.c set cindent
" autocmd BufEnter *.cpp,*.c ClangCompleteInit

"Python
autocmd BufEnter *.py setlocal smarttab
"Setting of python formatters(black)
let g:vim_isort_map=''
let g:black_linelength=150
let g:vim_isort_python_version = 'python3'
autocmd BufWritePre *.py execute ':Black'

inoremap jj <Esc>
"Disable highlight by pressing Esc twice
nnoremap <Esc><Esc> :nohlsearch<CR><Esc>

"f4でruby実行
nmap <F4> :!ruby %
"f5でpython3実行
nmap <f5> :!python3 %
"f6でcpp実行
nmap <F6> :!g++ % && ./a.out
"f7でgolang実行
nmap <F7> :!go run %
"f10でsource
nmap <F10> :source %

" set clipboard=unnamed,unnamedplus,autoselect "Sync clipboard with the system
"spell check
set spell
set spelllang=en,cjk
hi clear SpellBad
hi SpellBad cterm=underline
hi clear SpellCap
hi SpellCap cterm=underline,bold

" if $US_KEYBOARD == 1 "In normal/visual mode of US keyboard, change : to '
"   nnoremap ' :
"   nnoremap : '
"   vnoremap ' :
"   vnoremap : '
" endif

" enable undo over sessions.
set undofile
if !isdirectory(expand("$HOME/.vim/undodir"))
  call mkdir(expand("$HOME/.vim/undodir"), "p")
endif
set undodir=$HOME/.vim/undodir

"----------------Setting of Ctrlp------------------------------------------
let g:ctrlp_match_window = 'order:ttb,min:20,max:20,results:100' " マッチウインドウの設定. 「下部に表示, 大きさ20行で固定, 検索結果100件」
let g:ctrlp_show_hidden = 1 " .(ドット)から始まるファイルも検索対象にする
let g:ctrlp_types = ['fil'] "ファイル検索のみ使用
let g:ctrlp_extensions = ['funky', 'commandline'] " CtrlPの拡張として「funky」と「commandline」を使用

" CtrlPCommandLineの有効化
command! CtrlPCommandLine call ctrlp#init(ctrlp#commandline#id())

" CtrlPFunkyの有効化
let g:ctrlp_funky_matchtype = 'path'

"C++ DoxygenToolkit
"https://github.com/vim-scripts/DoxygenToolkit.vim
"cp plug directory to ~/.vim/plugged
":Dox
let g:DoxygenToolkit_briefTag_pre="@Synopsis  "
let g:DoxygenToolkit_paramTag_pre="@Param "
let g:DoxygenToolkit_returnTag="@Returns   "
let g:DoxygenToolkit_blockHeader="--------------------------------------------------------------------------"
let g:DoxygenToolkit_blockFooter="----------------------------------------------------------------------------"
let g:DoxygenToolkit_authorName="mizoc"
let g:DoxygenToolkit_licenseTag="MIT"

"setting of ultisnips
let g:UltiSnipsExpandTrigger="<cr>"
let g:UltiSnipsJumpForwardTrigger="<c-n>"
let g:UltiSnipsJumpBackwardTrigger="<c-p>"
let g:UltiSnipsSnippetDirectories=[$HOME.'/.vim/UltiSnips', $HOME.'/src/github.com/honza/vim-snippets/UltiSnips']
" let g:ulti_expand_or_jump_res = 0 "enterでスニペット展開
" function! Ulti_ExpandOrJump_and_getRes()
"     call UltiSnips#ExpandSnippetOrJump()
"     return g:ulti_expand_or_jump_res
" endfunction
" inoremap <CR> <C-R>=(Ulti_ExpandOrJump_and_getRes() > 0)?"":"\n"<CR>

"-------------------neocompleteの設定-----------------
let g:neocomplete#enable_at_startup = 1 "起動時に有効化

"settings of translate.vim
let g:translate_source = "en"
let g:translate_target = "ja"
let g:translate_popup_window = 1 "use pop-up window
"grでその行を翻訳
nmap gr <Plug>(Translate)
"visual mode で選択してtで翻訳
vmap t <Plug>(VTranslate)

".mdをmarkdown形式として読み込ませる
autocmd BufNewFile,BufRead *.{md,mdwn,mkd,mkdn,mark*} set filetype=markdown

"change cursor when insert mode
let &t_ti .= "\e[1 q"
let &t_SI .= "\e[5 q"
let &t_EI .= "\e[1 q"
let &t_te .= "\e[0 q"

"Setting of preview-markdown
let g:preview_markdown_vertical = 1
" let g:preview_markdown_parser = mdr
let g:preview_markdown_auto_update = 1

" ------------------ansiescの設定------------------
autocmd BufNewFile,BufRead *.log AnsiEsc

"------------------previmの設定----------------------
let g:previm_open_cmd = ''
nnoremap [previm] <Nop>
nmap <Space>p [previm]
nnoremap <silent> [previm]o :<C-u>PrevimOpen<CR>
nnoremap <silent> [previm]r :call previm#refresh()<CR>

"------------------vim-table-modeの設定---------------
let g:table_mode_corner = '|'
let g:table_mode_corner_corner='+'
let g:table_mode_header_fillchar='='
" silent autocmd BufNewFile,BufRead *.md,*.txt TableModeEnable

"-------------------ホワイトスペースの可視化設定-----------------------
let g:better_whitespace_enabled=1
let g:strip_whitespace_on_save=1
let g:strip_whitespace_confirm=0
let g:strip_only_modified_lines=1
let g:better_whitespace_filetypes_blacklist=['markdown', '<etc>', 'diff', 'gitcommit', 'unite', 'qf', 'help']
autocmd BufRead,BufEnter,BufNewFile *md let g:better_whitespace_enabled=0
autocmd BufRead,BufEnter,BufNewFile *md let g:better_whitespace_on_save=0


"---------------airlineの設定-------------
set laststatus=2
"タブに番号
let g:airline#extensions#tabline#buffer_idx_mode = 1
let g:airline_powerline_fonts = 1
let g:airline#extensions#tabline#enabled = 1

"Ctrl-mでタブの切り替え
nmap <C-m> <Plug>AirlineSelectPrevTab
let g:airline#extensions#tabline#buffer_idx_mode = 1
let g:airline#extensions#whitespace#mixed_indent_algo = 1
"タブを大文字にする
let g:airline#extensions#tabline#buffer_idx_format = {
            \'0':'0',
            \'1':'1',
            \'2':'2',
            \'3':'3',
            \'4':'4',
            \'5':'5',
            \'6':'6',
            \'7':'7',
            \'8':'8',
            \'9':'9',}
let g:airline_theme = 'simple'

if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

" unicode symbols
let g:airline_left_sep = '»'
let g:airline_left_sep = '▶'
let g:airline_right_sep = '«'
let g:airline_right_sep = '◀'
let g:airline_symbols.crypt = '🔒'
let g:airline_symbols.linenr = '␊'
let g:airline_symbols.linenr = '␤'
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.maxlinenr = '☰'
let g:airline_symbols.maxlinenr = ''
let g:airline_symbols.branch = '⎇'
let g:airline_symbols.paste = 'ρ'
let g:airline_symbols.paste = 'Þ'
let g:airline_symbols.paste = '∥'
let g:airline_symbols.spell = 'Ꞩ'
let g:airline_symbols.notexists = '∄'
let g:airline_symbols.whitespace = 'Ξ'

" powerline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" -------------------Setting of Nerdtree---------------------
" " gitアイコン設定
" let g:NERDTreeIndicatorMapCustom = {
" 			\ "Modified"  : "✹",
" 			\ "Staged"    : "✚",
" 			\ "Untracked" : "✭",
" 			\ "Renamed"   : "➜",
" 			\ "Unmerged"  : "═",
" 			\ "Deleted"   : "✖",
" 			\ "Dirty"     : "✗",
" 			\ "Clean"     : "✔︎",
" 			\ "Unknown"   : "?"
" 			\ }
let g:NERDTreeShowIgnoredStatus = 1
" ファイルアイコンの表示有効化
let g:WebDevIconsUnicodeDecorateFolderNodes = 1
" ブックマーク初期表示
let g:NERDTreeShowBookmarks=1
" 起動時に実行(ファイル名無指定時のみ)
" autocmd StdinReadPre * let s:std_in=1
" autocmd VimEnter * if argc() == 0 && !exists("s:std_in") | NERDTree | endif
"ctrl-eで開く
nnoremap <silent><C-e> :NERDTreeToggle<CR>
" sign of Directory
let g:NERDTreeDirArrows = 1
let g:NERDTreeDirArrowExpandable  = '▶'
let g:NERDTreeDirArrowCollapsible = '▼'
" NERDTress File highlighting
function! NERDTreeHighlightFile(extension, fg, bg, guifg, guibg)
    exec 'autocmd filetype nerdtree highlight ' . a:extension .' ctermbg='. a:bg .' ctermfg='. a:fg .' guibg='. a:guibg .' guifg='. a:guifg
    exec 'autocmd filetype nerdtree syn match ' . a:extension .' #^\s\+.*'. a:extension .'$#'
endfunction
call NERDTreeHighlightFile('py',     'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('md',     'blue',    'none', '#3366FF', '#151515')
call NERDTreeHighlightFile('yml',    'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('config', 'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('conf',   'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('json',   'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('html',   'yellow',  'none', 'yellow',  '#151515')
call NERDTreeHighlightFile('styl',   'cyan',    'none', 'cyan',    '#151515')
call NERDTreeHighlightFile('css',    'cyan',    'none', 'cyan',    '#151515')
call NERDTreeHighlightFile('rb',     'Red',     'none', 'red',     '#151515')
call NERDTreeHighlightFile('asm',     'Red',     'none', 'cyan',     '#151515')
call NERDTreeHighlightFile('cpp',     'blue',     'none', 'red',     '#151515')
call NERDTreeHighlightFile('c',     'green',     'none', 'red',     '#151515')
call NERDTreeHighlightFile('js',     'Red',     'none', '#ffa500', '#151515')
call NERDTreeHighlightFile('sh',    'red', 'none', '#ff00ff', '#151515')

"complete by tab
let g:SuperTabContextDefaultCompletionType = "context"
let g:SuperTabDefaultCompletionType = "<c-n>"
let g:jedi#completions_command = "<c-n>"

"Settings of braceless
autocmd FileType python BracelessEnable +indent +fold "+highlight-cc

"Setting of vim-go
" autocmd BufNewFile,BufRead *.go let g:go_fmt_command = "goimports"
" let g:syntastic_go_checkers = ['golint', 'govet', 'errcheck']

"settings of vim-indent-guides
let g:indent_guides_exclude_filetypes = ['help', 'nerdtree', 'vimrc'] "無効
let g:indent_guides_enable_on_vim_startup = 1
let g:indent_guides_guide_size = 1

"setting of vim-sonictemplate
"my template
let g:sonictemplate_vim_template_dir = [
            \ '~/.dotfiles/template'
            \]

"setting of clang
let g:clang_c_option = '-std=c11'
let g:clang_cpp_option = '-std=c++1z'
let g:clang_format_style = 'Google'
let g:clang_format_auto = 1
let g:clang_check_syntax = 1
let g:clang_format_style#style_options = {
            \ "Standard" : "C++11",
            \ "AlignAfterOpenBracket" : "true",
            \ "AlignConsecutiveAssignments" : "true",
            \ "AlignEscapedNewlines" : "Right",
            \ "AlignTrailingComments" : "true",
            \ "ColumnLimit" : "150",
            \ "AllowShortIfStatementsOnASingleLine" : "true",
            \ "AllowShortBlocksOnASingleLine" : "true",
            \ "AllowShortLoopsOnASingleLine" : "true",
            \ "AlwaysBreakBeforeMultilineStrings" : "true"}

"Setting of vim-python-pep8-indent
let g:python_pep8_indent_hang_closing = 1

"Setting of simplenote.vim
" source ~/.simplenoterc
" let g:SimplenoteFiletype = "markdown"
" let g:SimplenoteVertical = 1
" command Todo simplenoteOpen -o todo f4bcafa237d24446bbfa3f15e5c5fadf

" オムニ補完設定
autocmd FileType typescript setlocal omnifunc=lsp#complete

"Settings of vim-closetag
let g:closetag_filenames = '*.html,*.xhtml,*.phtml'
let g:closetag_xhtml_filenames = '*.xhtml,*.jsx'
let g:closetag_filetypes = 'html,xhtml,phtml'
let g:closetag_xhtml_filetypes = 'xhtml,jsx'
let g:closetag_emptyTags_caseSensitive = 1
let g:closetag_regions = {
            \ 'typescript.tsx': 'jsxRegion,tsxRegion',
            \ 'javascript.jsx': 'jsxRegion',
            \ }
let g:closetag_shortcut = '>'
let g:closetag_close_shortcut = '<leader>>'

"Leader
let mapleader="\<Space>"
"leader-sでプレビュー置換の起動
nnoremap <leader>s :OverCommandLine<CR>:%s/
" leader-tでツリー表示・非表示
nnoremap <silent><leader>t :NERDTreeToggle<CR>
" leader-iでインデント整形
nnoremap <leader>i gg=G
"leader-wで保存
nnoremap <leader>w :w<cr>
"leader-qで終了
nnoremap <leader>q :q<cr>
"leader-jで画面間移動
nnoremap <leader>j <C-w><C-w>
"leader-hでコマンド履歴起動
nnoremap <leader>h :CtrlPCommandLine<cr>
" Paste mode toggle by leader-p  # This is no longer necessary because of new feature, bracketed paste mode after vim8.0
" nnoremap <leader>p :set paste<cr>
" nnoremap <leader>pp :set nopaste<cr>
"leader-oでsplit
nnoremap <leader>o :split<cr>
"leader-oでvs
nnoremap <leader>e :vsplit<cr>
"leader-a+hjklでpain間の移動
noremap <c-h> <C-w><c-h>
noremap <c-j> <C-w><c-j>
noremap <c-k> <C-w><c-k>
noremap <c-l> <C-w><c-l>

"setting of vim-fugitive
nnoremap <leader>gs :tab sp<CR>:Gstatus<CR>:only<CR>
nnoremap <leader>ga :Gwrite<CR>
nnoremap <leader>gc :Gcommit<CR>
nnoremap <leader>gl :Git log<CR>
nnoremap <leader>gh :tab sp<CR>:0Glog<CR>
nnoremap <leader>gp :Gpush<CR>
nnoremap <leader>gd :Gvdiff<CR>
