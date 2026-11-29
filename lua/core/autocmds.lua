-- Predefined Augroups
local augroups = require("core.augroups")

-- Highlight Text On Yank
vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  group = augroups.yank_highlight,
  callback = function()
    vim.highlight.on_yank()
  end
})

-- FileType settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua" },
  callback = function()
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.bo.shiftwidth = 2
  end,
})

-- Auto-save when leaving a buffer or losing focus
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.bo.buftype == "" then
      vim.cmd("silent! write")
    end
  end,
  desc = "Auto save buffers",
})

-- Reapply highlights whenever the colorscheme changes
-- local highlights = require("config.highlights")
-- vim.api.nvim_create_autocmd("ColorScheme", {
--   pattern = "*",
--   group = augroups.highlights,
--   callback = highlights.apply,
-- })
