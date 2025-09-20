syntax on

let g:vimtex_syntax_conceal = {'accents': 0, 'greek': 0, 'math_bounds': 0, 'math_delimiters': 0, 'math_fracs': 0, 'math_super_sub': 0, 'math_symbols': 0}
let g:vimtex_syntax_conceal_disable = 1
let g:tex_conceal = ""

set autoindent    
set expandtab       
set tabstop=2       
set shiftwidth=2    
set softtabstop=2   
set smarttab      
set relativenumber
set number
set mouse=a

" Always show the signcolumn, otherwise it would shift the text each time
" diagnostics appear/become resolved.
if has("nvim-0.5.0") || has("patch-8.1.1564")
  " Recently vim can merge signcolumn and number column into one
  set signcolumn=number
else
  set signcolumn=yes
endif

" set statusline=
" set statusline+=\ %f
" set statusline+=\ %r
" set statusline+=\ %{coc#status()}%{get(b:,'coc_current_function','')}
" set statusline+=%m
" set statusline+=%=
" set statusline+=%#CursorColumn#
" set statusline+=\ %y
" set statusline+=\ %{&fileencoding?&fileencoding:&encoding}
" set statusline+=\[%{&fileformat}\]
" set statusline+=\ %p%%
" set statusline+=\ %l:%c
" set statusline+=\ 

call plug#begin()
Plug 'joshdick/onedark.vim'
Plug 'scrooloose/syntastic'
Plug 'sheerun/vim-polyglot'
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
" Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'liuchengxu/vista.vim'
Plug 'puremourning/vimspector', {
  \ 'do': 'python3 install_gadget.py --enable-vscode-cpptools'
  \ }

Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'hrsh7th/nvim-cmp'
Plug 'SirVer/ultisnips'
Plug 'quangnguyen30192/cmp-nvim-ultisnips'
Plug 'onsails/lspkind-nvim'
Plug 'nvimdev/lspsaga.nvim'

" Track the engine.
Plug 'SirVer/ultisnips'

" Snippets are separated from the engine. Add this if you want them:
Plug 'honza/vim-snippets'

" Plug 'weilbith/nvim-code-action-menu'
Plug 'aznhe21/actions-preview.nvim'

Plug 'nvim-lualine/lualine.nvim'
" If you want to have icons in your statusline choose one of these
Plug 'kyazdani42/nvim-web-devicons'
Plug 'neovim/nvim-lspconfig'
Plug 'lewis6991/impatient.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'onsails/lspkind.nvim'
Plug 'numToStr/Comment.nvim'
" Plug 'lewis6991/gitsigns.nvim'
Plug 'xiyaowong/nvim-transparent'
Plug 'patstockwell/vim-monokai-tasty'
Plug 'Everblush/everblush.nvim', { 'as': 'everblush' }
Plug 'ellisonleao/glow.nvim'

Plug 'williamboman/mason.nvim'

Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
Plug 'MunifTanjim/nui.nvim'

call plug#end()

lua << EOF
require("main")
EOF

" colorscheme onedark
colorscheme dracula
