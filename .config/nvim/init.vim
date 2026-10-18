" ========================
" Plugin Manager
" ========================

" Auto-install plugin manager
if empty(glob('~/.config/nvim/autoload/plug.vim'))
    silent execute '!curl -fLo '.$XDG_CONFIG_HOME.'/nvim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()

" Dependencies
Plug 'nvim-lua/plenary.nvim'                        " File Tree, Todo
Plug 'MunifTanjim/nui.nvim'                         " File Tree

" Colors
Plug 'catppuccin/nvim'                              " Catppuccin

" UI Plugins
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } } " Fuzzy Finder FZF
Plug 'junegunn/fzf.vim'                             " FZF Vim Options
Plug 'nvim-lualine/lualine.nvim'                    " Status Bar
Plug 'akinsho/bufferline.nvim'                      " Buffer Bar
Plug 'nvim-tree/nvim-web-devicons'                  " Glyphs
Plug 'nvim-neo-tree/neo-tree.nvim'                  " File Tree
Plug 'folke/todo-comments.nvim'                     " Todo Highlights

" Code Plugins
Plug 'tpope/vim-commentary'                         " Comments
Plug 'raimondi/delimitmate'                         " Brackets
Plug 'tpope/vim-fugitive'                           " Git
Plug 'lewis6991/gitsigns.nvim'                      " Git Signs
Plug 'tpope/vim-sleuth'                             " Auto Indent
Plug 'lukas-reineke/indent-blankline.nvim'          " Indent Lines

" Markdown Plugins
Plug 'nvim-treesitter/nvim-treesitter'
Plug 'MeanderingProgrammer/render-markdown.nvim'

call plug#end()

"Plug 'moll/vim-bbye'                               " Persistent Splits
"Plug 'tpope/vim-obsession'                         " Persistent Sessions
"Plug 'SirVer/ultisnips'                            " Snippet Manager

" ========================
" Colorscheme
" ========================

" Light: morning, peachpuff
" Dark: default, base16-ashes, slate, desert, habamax, sorbet
" Both: wildcharm, retrobox, lunaperche

set termguicolors
lua << EOF
require("catppuccin").setup({
    flavour = "auto", -- latte, frappe, macchiato, mocha
    background = { -- :h background
        light = "latte",
        dark = "frappe",
    },
})
EOF
colorscheme catppuccin-nvim " catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha

" ========================
" General Settings
" ========================

" Behavior
syntax enable           " Enable syntax highlighting
set nocompatible        " Disable Vi-compatible mode
set hidden              " Enable hidden (bg) buffers
set mouse=a             " Enable mouse support
set encoding=utf-8      " Use utf-8 encoding
set clipboard+=unnamed  " Enabling system clipboard

" Line
set number              " Show line numbers
set linebreak           " Don't break in between words
set nofixeol            " Don't restore missing eol

" Undos, Backups & Swaps
set noswapfile          " Don't use swap files
set nobackup            " Don't use backup files
set nowritebackup       " Don't backup before overwrite

" Indents
set breakindent         " Continue indent on wrap
set autoindent          " Keep current indent on subsequent lines
set smartindent         " Guess and auto apply indents

" Scroll
set scrolloff=8         " Keep cursor 8 lines away from top/bottom
set sidescrolloff=8     " Keep cursor 8 lines away from left/right

" Search
set incsearch           " Live highlight matches
set hlsearch            " Highlight all matches
set ignorecase          " Case insensitive search
set smartcase           " Unless uppercase is used

" UI
set signcolumn=yes      " Always show signcolumn
set laststatus=2        " Enable status line
set cursorline          " Enable cursor line indicator
set wildmenu            " Enable command mode completions
set noshowmode          " Hide display mode below status bar

" Spaces and Tabs
set tabstop=4
set shiftwidth=4
set expandtab

" Performance
set updatetime=250
set timeoutlen=300

" Whitespace Characters
set list
set listchars=tab:»\ ,trail:·,extends:>,precedes:<,nbsp:␣

" Splits
set splitright
set splitbelow

" ========================
" Keymaps
" ========================

" Space as leader
let mapleader = " "

" Buffer navigation
nnoremap <S-L> :bnext<CR>
nnoremap <S-H> :bprev<CR>

" Split navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Resize splits
nnoremap <S-Left>  <C-w><
nnoremap <S-Down>  <C-w>-
nnoremap <S-Up>    <C-w>+
nnoremap <S-Right> <C-w>>

" Reposition cursor
nnoremap J mzJ`z
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

" Misc
nnoremap // :noh<CR>
nnoremap Q :bdelete! %<CR>
nnoremap <leader>qq :qa!<CR>

" Todo Comments
nnoremap ]t :lua require('todo-comments').jump_next()<CR>
nnoremap [t :lua require('todo-comments').jump_prev()<CR>

" Neo Tree
nnoremap <C-n> :Neotree toggle<CR>

" Bufferline
nnoremap gb :BufferLinePick<CR>

" Gitsigns
nnoremap ]g :Gitsigns next_hunk<CR>
nnoremap [g :Gitsigns prev_hunk<CR>
nnoremap gl :Gitsigns blame_line<CR>
nnoremap gi :Gitsigns preview_hunk<CR>

" ========================
" Plugin Configurations
" ========================

" Markdown
lua << EOF
require('render-markdown').setup({
    heading = { border = true },
    indent = {
        enabled = false,
        render_modes = false,
        per_level = 2,
        skip_level = 1,
        skip_heading = false,
        icon = '▎',
        priority = 0,
        highlight = 'RenderMarkdownIndent',
    },
})
EOF

" Todo Comments
lua << EOF
require('todo-comments').setup{}
EOF

" Bufferline
lua << EOF
require('bufferline').setup{}
EOF

" Indent Blankline
lua << EOF
require("ibl").setup{}
EOF

" Gitsigns
lua << EOF
require('gitsigns').setup{
    signs = {
        add          = { text = '+' },
        change       = { text = '~' },
        delete       = { text = '-' },
        topdelete    = { text = '-' },
        changedelete = { text = '_' },
        untracked    = { text = '?' },
    },
    signs_staged = {
        add          = { text = '+' },
        change       = { text = '~' },
        delete       = { text = '-' },
        topdelete    = { text = '-' },
        changedelete = { text = '_' },
        untracked    = { text = '?' },
    },
}
EOF

" Lualine
lua << EOF
require('lualine').setup {
    options = {
        theme = 'auto',
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = { 'neo-tree', 'gitsigns-blame' },
    },
    sections = {
        lualine_b = {'branch', 'diagnostics'},
    },
}
EOF

" FZF
let g:fzf_vim = {}
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.9, 'relative': v:true } }
let g:fzf_colors =
\ { 'fg':      ['fg', 'Normal'],
  \ 'bg':      ['bg', 'Normal'],
  \ 'hl':      ['fg', 'Comment'],
  \ 'fg+':     ['fg', 'CursorLine', 'CursorColumn', 'Normal'],
  \ 'bg+':     ['bg', 'CursorLine', 'CursorColumn'],
  \ 'hl+':     ['fg', 'Statement'],
  \ 'info':    ['fg', 'PreProc'],
  \ 'border':  ['fg', 'Ignore'],
  \ 'prompt':  ['fg', 'Conditional'],
  \ 'pointer': ['fg', 'Exception'],
  \ 'marker':  ['fg', 'Keyword'],
  \ 'spinner': ['fg', 'Label'],
  \ 'header':  ['fg', 'Comment'] }
nnoremap <Leader>ff :Files<CR>|   " Find files
nnoremap <Leader>fb :Buffers<CR>| " Find buffers
nnoremap <Leader>fr :History<CR>| " Find recent files
nnoremap <Leader>fh :Help<CR>|    " Find help tags
nnoremap <Leader>ft :GFiles<CR>|  " Search git tracked files
nnoremap <Leader>fc :GFiles?<CR>| " Search git changed files
nnoremap <Leader>fg :Rg<CR>|      " Live grep project directory
nnoremap <Leader>fl :BLines<CR>|  " Grep lines in current buffer

" Start Obsession (Auto session saving)
" autocmd VimEnter * Obsession
