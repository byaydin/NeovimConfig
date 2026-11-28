-- Core Settings
require("core")

-- Plugin Manager
require("config.lazy")

-- Colorscheme
vim.schedule(function()
  -- vim.cmd("colorscheme onedark")
  -- vim.cmd("colorscheme catppuccin")
  vim.cmd("colorscheme tokyonight")
end)
