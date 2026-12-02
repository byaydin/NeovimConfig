-- Leader Keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Clipboard
vim.schedule(function()
	vim.opt.clipboard = "unnamedplus"
end)

-- Enable true color support
vim.opt.termguicolors = true

-- Indentation & Formatting
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.cindent = true
vim.opt.textwidth = 100
vim.opt.wrap = false

-- Buffer
vim.opt.hidden = true
vim.opt.swapfile = false
vim.opt.undofile = true

-- Command Line
vim.opt.inccommand = "split"
vim.opt.confirm = true
vim.opt.showmode = false

-- Completion
vim.opt.completeopt = "menuone,noselect"
vim.opt.pumheight = 10

-- Window Splitting
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Timings
vim.opt.timeoutlen = 300
vim.opt.updatetime = 250

-- Line Number
vim.opt.number = true
vim.opt.relativenumber = true

-- Sign Column
vim.opt.signcolumn = "yes"

-- Mouse
vim.opt.mouse = ""

-- Scrolling
vim.opt.scrollback = 10000
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10

-- Searching
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- UI
vim.opt.cursorline = false
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.laststatus = 3
vim.opt.fillchars = { eob = " " }
