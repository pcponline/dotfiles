vim.opt.runtimepath:prepend(vim.env.HOME .. "/.vim")
vim.opt.runtimepath:append(vim.env.HOME .. "/.vim/after")
vim.opt.packpath = vim.opt.runtimepath:get()

vim.cmd("source ~/.vimrc")

local plugins = {
  "treesitter",
  "gitsigns",
  -- "harpoon",
  -- "zettelkasten",
  "telescope",
  "autopairs",
  "nvim_highlight_colors",
}

if vim.fn.has("nvim-0.10") == 1 then
  for _, plugin in ipairs(plugins) do
    require("plugins." .. plugin)
  end
end

--vim.cmd([[
--    " base default color changes (gruvbox dark friendly)
--    hi CursorLine guibg=#32302F guifg=NONE
--    hi ColorColumn ctermbg=238 guibg=#0A0A0A
--    hi StatusLine ctermfg=black ctermbg=NONE
--    hi StatusLineNC ctermfg=black ctermbg=NONE
--    hi Normal ctermbg=NONE
--    hi Special ctermfg=cyan
--    hi LineNr ctermfg=black ctermbg=NONE
--    hi SpecialKey ctermfg=black ctermbg=NONE
--    hi ModeMsg ctermfg=black cterm=NONE ctermbg=NONE
--    hi MoreMsg ctermfg=black ctermbg=NONE
--    hi NonText ctermfg=black ctermbg=NONE guifg=#1A1A1A
--    hi vimGlobal ctermfg=black ctermbg=NONE
--    hi ErrorMsg ctermbg=234 ctermfg=darkred cterm=NONE
--    hi Error ctermbg=234 ctermfg=darkred cterm=NONE
--    hi SpellBad ctermbg=234 ctermfg=darkred cterm=NONE
--    hi SpellRare ctermbg=234 ctermfg=darkred cterm=NONE
--    hi Search ctermbg=236 ctermfg=darkred
--    hi vimTodo ctermbg=236 ctermfg=darkred
--    hi Todo ctermbg=236 ctermfg=darkred
--    hi IncSearch ctermbg=236 cterm=NONE ctermfg=darkred
--    hi MatchParen ctermbg=236 ctermfg=darkred
--    hi SignColumn ctermbg=NONE " make gutter less annoying
--    hi WinBar ctermfg=black ctermbg=NONE cterm=NONE
--    hi Whitespace ctermfg=238 guifg=#1C1C1C
--]])

vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "🔥",
			[vim.diagnostic.severity.WARN] = "❗️",
			[vim.diagnostic.severity.INFO] = "✨",
			[vim.diagnostic.severity.HINT] = "💡",
		},
	},
	virtual_text = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})

-- Set cursor highlight with background color
-- vim.cmd("highlight Cursor guibg=#928374 guifg=NONE")
-- vim.cmd("highlight Cursor guibg=NONE guifg=#2a283e")

---- Set the statusline without background colors
--vim.opt.statusline = "%f %m %r %= %y %l:%c %p%%"

-- This reorders the column to: Fold | Line Number | Sign Column
-- vim.opt.statuscolumn = "%C%l%s"

-- Set minimal number of columns to use for the line number
vim.opt.numberwidth = 1

local screenkey_available = vim.fn.has("nvim-0.10") == 1
	and vim.fn.getenv("NVIM_SCREENKEY") ~= nil
	and pcall(require, "screenkey")

if screenkey_available then
  local sckey = require("screenkey")
	vim.o.winbar = "%{%v:lua.require('screenkey').get_keys()%}"
	sckey.setup({
		win_opts = {
			width = 90,
		},
	})
	vim.api.nvim_set_hl(0, "WinBar", { link = "CursorLine" })
	if not sckey.statusline_component_is_active() then
		sckey.toggle_statusline_component()
	end
	vim.api.nvim_set_keymap("n", "<leader>sc",
    ":Screenkey toggle_statusline_component<CR>",
      { noremap = true, silent = true })
end

local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

-- Additional keymap (telescope)
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<C-p>", function()
	builtin.find_files({
		find_command = {
     "fd",
      "--type", "f",
      "--strip-cwd-prefix",
      "--exclude",
      ".git",
      "--exclude",
      "node_modules",
      "--hidden",
		},
	})
end, opts)

keymap("n", "<leader>of", function()
	builtin.oldfiles({
		only_cwd = true,
	})
end, opts)

keymap("n", "<leader>lg", function()
	builtin.live_grep()
end, opts)

keymap("n", "<leader>fb", function()
	builtin.buffers()
end, opts)

keymap("n", "<leader>fh", function()
	builtin.help_tags()
end, opts)

keymap("n", "<leader>fc", function()
	builtin.commands()
end, opts)

keymap("n", "<leader>fr", function()
	builtin.resume()
end, opts)

keymap("n", "<leader>fq", function()
	builtin.quickfix()
end, opts)

keymap("n", "<leader>f/", function()
	builtin.current_buffer_fuzzy_find()
end, opts)

--keymap("x", "K", ":move '<-2<CR>gv-gv", opts)
--keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
