-- vim clean config
local ts = vim.treesitter
vim.treesitter.start = function() end
vim.treesitter.stop = function() end

vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

vim.api.nvim_create_autocmd("filetype", {
  pattern = "lua",
  callback = function()
    vim.treesitter.stop()
  end,
})

function grepprompt()
  local word = vim.fn.input('search for: ')
  if word ~= '' then
    vim.cmd('silent! grep ' .. vim.fn.shellescape(word) .. ' -g "!{node_modules,.git}/**"')
    vim.cmd('copen')
  end
end

local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

keymap("n", "<leader>nw", ":set nowrap!<cr>", opts)
keymap("n", "<leader>ww", ":cwindow<cr>", opts)
keymap("n", "<leader>wo", ":copen<cr>", opts)
keymap("n", "<leader>wc", ":cclose<cr>", opts)
keymap("n", "<leader>gw", ":silent! grep <c-r><c-w> -g '!{node_modules,.git}/**'<cr>", opts)
keymap("n", "<leader>gs", grepprompt, opts)
keymap("n", "<leader>n", ":cnext<cr>", opts)
keymap("n", "<leader>p", ":cprev<CR>", opts)

vim.cmd([[
  set nocompatible
  set nofixendofline
  set nowrap
  set number
  set ttyfast
  set hidden
  set wrapscan
  set autoindent
  set smartindent
  set expandtab
  "set tabstop=3
  "set softtabstop=2
  "set shiftwidth=2
  set smarttab
  set scrolloff=3
  set shortmess=caoOtTI
  set nobackup
  set noswapfile
  set nowritebackup
  set icon
  set wildmenu
  set showmode
  set textwidth=72
  set background=dark
  "filetype on
  "filetype plugin on
  set listchars=space:*,trail:*,nbsp:*,extends:>,precedes:<,tab:\|>
  set listchars+=eol:↩
  setlocal ruler
  setlocal laststatus=0
  set ruf=%30(%=%#LineNr#%.50F\ [%{strlen(&ft)?&ft:'none'}]\ %l:%c\ %p%%%)
  set clipboard=unnamedplus
  set termguicolors
  colorscheme retrobox
  highlight Normal guifg=#d4be98 guibg=NONE
  highlight NonText guibg=NONE
  highlight SpellBad guibg=#1c1c1c guifg=#d70000 gui=NONE
  highlight SpellRare guibg=#1c1c1c guifg=#d70000 gui=NONE
  highlight CursorLine guibg=#282828 guifg=NONE
  highlight StatusLine guibg=#303030 guifg=NONE gui=NONE
]])

