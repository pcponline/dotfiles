-- vim clean config
vim.g.mapleader = ","
vim.g.maplocalleader = "\\"

function GrepPrompt()
  local word = vim.fn.input('Search for: ')
  if word ~= '' then
    vim.cmd('silent! grep ' .. vim.fn.shellescape(word) .. ' -g "!{node_modules,.git}/**"')
    vim.cmd('copen')
  end
end

local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

keymap("n", "<leader>nw", ":set nowrap!<CR>", opts)
keymap("n", "<leader>ww", ":cwindow<CR>", opts)
keymap("n", "<leader>wo", ":copen<CR>", opts)
keymap("n", "<leader>wc", ":cclose<CR>", opts)
keymap("n", "<leader>gw", ":silent! grep <C-R><C-W> -g '!{node_modules,.git}/**'<CR>", opts)
keymap("n", "<leader>gs", GrepPrompt, opts)
keymap("n", "<leader><M-,>", ":cnext<CR>", opts)
keymap("n", "<leader><M-.>", ":cprev<CR>", opts)

vim.cmd([[
  set nocompatible
  set nowrap
  set number
  set ttyfast
  set hidden
  set expandtab
  set tabstop=4
  set softtabstop=4
  set smarttab
  set shiftwidth=4
  set scrolloff=3
  filetype on
  filetype plugin on
  set ruler
  set laststatus=0
  set ruf=%30(%=%#LineNr#%.50F\ [%{strlen(&ft)?&ft:'none'}]\ %l:%c\ %p%%%)
  set clipboard=unnamedplus
  set background=dark
  colorscheme retrobox
  highlight Normal guifg=#d4be98 guibg=NONE
  highlight NonText guibg=NONE
  highlight SpellBad guibg=#1c1c1c guifg=#d70000 gui=NONE
  highlight SpellRare guibg=#1c1c1c guifg=#d70000 gui=NONE
  highlight CursorLine guibg=#282828 guifg=NONE
  highlight StatusLine guibg=#303030 guifg=NONE gui=NONE
]])

