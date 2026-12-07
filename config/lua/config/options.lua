vim.hl.priorities.semantic_tokens = 90
-- Appearance
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

-- Bar
vim.opt.laststatus = 3
vim.opt.statusline = " %f %m %= %l:%c "
vim.opt.showmode = false

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- Navigation
vim.opt.scrolloff = 5
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Persistence
vim.opt.undofile = true

-- Project configuration
vim.opt.exrc = true

-- Netrw
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3
vim.g.netrw_winsize = 24
