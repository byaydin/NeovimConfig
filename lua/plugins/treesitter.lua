-- return {
--   {
--     "nvim-treesitter/nvim-treesitter",
--     branch = "master",
--     build = ":TSUpdate",
--     config = function()
--       require("nvim-treesitter.configs").setup({
--         modules = {},
--         sync_install = false,
--         ignore_install = {},
--         auto_install = true,
--         ensure_installed = {
--           "lua",
--           "vim",
--           "vimdoc",
--           "javascript",
--           "typescript",
--           "tsx",
--           "html",
--           "css",
--           "scss",
--           "json",
--           "jsonc",
--           "yaml",
--           "markdown",
--           "markdown_inline",
--           "bash",
--         },
--         highlight = {
--           enable = true,
--         },
--         indent = {
--           enable = true,
--         },
--       })
--     end,
--   },
-- }


return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      -- Configure nvim-treesitter
      require("nvim-treesitter").setup()

      -- Install parsers
      require("nvim-treesitter").install({
        "lua",
        "vim",
        "vimdoc",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "scss",
        "json",
        "jsonc",
        "yaml",
        "markdown",
        "markdown_inline",
        "bash",
      })

      -- Enable Treesitter highlighting
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
