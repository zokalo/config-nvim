-- Configure Neovim itself

-- Disable netrw (nvim-tree replaces it)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Install & configure plugin manager
require("plugin-manager")
-- built-in Neovim command for file type specific features
-- (indentations, shebangs, wraps & etc)
vim.cmd("filetype plugin indent on")


-- ========================================================
-- Set global defaults (if not overridden by filetype plugin)
-- https://neovim.io/doc/user/quickref/#option-list

vim.opt.number = true
-- vim.opt.relativenumber = true

-- tabs & indent
vim.opt.tabstop = 4 -- how to render tabs
vim.opt.shiftwidth = 4 -- autoindent step size
vim.opt.expandtab = true -- use spaces instead of tabs
vim.opt.autoindent = true -- start new lines with same indent as current
-- opt.smartindent = true -- supersseded by filetype plugin indent 

-- editor visualappearance
vim.opt.laststatus = 0 -- hide status bar at bottom
vim.opt.cursorline = true -- highlight the screen line of the cursor
vim.opt.cursorlineopt = "number" -- highlight only line number of cursor's line
vim.opt.signcolumn = "number" -- show git/lsp/breakpoint signs merged with line nums
vim.opt.wrap = false -- no line wrapping (if not overridden by filetype plugin)
vim.opt.list = true -- show special characters (see next line)
vim.opt.listchars = { tab = "→ ", trail = "-", space = "·" }
-- vim.opt.colorcolumn = "80,100,120" -- line width ruler replaced with virt-column plugin
-- vim.opt.termguicolors = true -- default value in nvim
-- vim.opt.background = "dark" -- default value

-- clipboard
vim.opt.clipboard = "unnamedplus" -- use system clipboard for all yank/paste

-- search settings
vim.opt.ignorecase = true
vim.opt.smartcase = true -- no ignore case when pattern has uppercase
vim.opt.incsearch = true -- highlight match while typing search patter
vim.opt.hlsearch = true -- highlight matches with last search pattern

-- split windows
vim.opt.splitbelow = true -- hor split new window should be below, not on top (?)
vim.opt.splitright = true -- ver split new window should on on right side, not left

-- session restore (auto-session): buffers, folds, layout, etc.
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- autosave files inside git repos
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave" }, {
  callback = function()
    if vim.bo.modified and vim.fn.finddir(".git", ".;") ~= "" then
      vim.cmd("silent! write")
    end
  end,
})
