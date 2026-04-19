" Line numbers
set number
set relativenumber
set cindent
set cinoptions=(0,u0,U0
call plug#begin('~/.vim/plugged')

Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs'
Plug 'tomasiser/vim-code-dark'

call plug#end()
" Indentation
set tabstop=2
set shiftwidth=2
set expandtab
set autoindent
filetype plugin indent on
" Visual
set colorcolumn=80
set cursorline
set scrolloff=8
syntax on
set termguicolors
set background=dark
colorscheme codedark


" Search
set incsearch
set hlsearch
set ignorecase
set smartcase

" Quality of life
set mouse=a
set clipboard=unnamedplus
set nowrap
set showmatch
set wildmenu
set backspace=indent,eol,start

" No swap file clutter
set noswapfile
set nobackup

" Status line
set laststatus=2
set ruler
set showcmd
let &t_SI = "\e[6 q"
let &t_EI = "\e[2 q"

" --- File finding ---
set path=.,src/**,include/**,tests/**,   " recursive search in project dirs
set wildmenu                            " show completion matches in a menu
set wildmode=longest:full,full          " complete longest match, then cycle
set wildignore+=*/build/*,*.o,*.obj,*.a,*.so,*.dylib
set wildignore+=*/.git/*,*/.cache/*,tags

" --- Buffer behavior (needed for the workflow) ---
set hidden                              " allow switching buffers with unsaved changes

" --- Header/source switching for C++ ---
nnoremap <leader>h :e %:r.hpp<CR>
nnoremap <leader>c :e %:r.cpp<CR>

" --- coc.nvim config ---

" Use <Tab> to trigger completion and navigate the popup menu
inoremap <silent><expr> <Tab>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-Tab> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Use <CR> (Enter) to confirm the selected completion
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Go-to-definition and friends
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

" Hover to show documentation / type info
nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Jump between diagnostics (errors and warnings)
nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)

" Rename symbol across the project
nmap <leader>rn <Plug>(coc-rename)

" Format current buffer
nmap <leader>f :call CocAction('format')<CR>
