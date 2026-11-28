return {
  "nvim-tree/nvim-tree.lua",

  -- Disable netrw before NvimTree loads to prevent conflicts
  init = function()
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
  end,

  opts = {
    view = {
      width = require("config.nvim-tree").min_width
    }
  },

  config = function(_, opts)
    --- Setup NvimTree with the provided options
    --- @diagnostic disable-next-line: different-requires
    require("nvim-tree").setup(opts)

    --- Load additional custom configuration for NvimTree
    --- @diagnostic disable-next-line: different-requires
    require("config.nvim-tree")

    -- keymaps
    local map = require("utils.mapping").set

    map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree" });
  end
}
