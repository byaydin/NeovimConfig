return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      require("mason").setup()

      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local servers = {
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "jsonls",
        "eslint",
        "emmet_language_server",
        "lua_ls",

        "clangd",
        "pyright",
        "gopls",
        "rust_analyzer",
        "intelephense",
        "bashls",
        "dockerls",
        "sqlls",
        "yamlls",
        "marksman",
        "taplo",
      }

      for _, server in ipairs(servers) do
        local opts = {
          capabilities = capabilities,
        }

        -- Lua Language Server configuration
        if server == "lua_ls" then
          opts.settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" },
              },
              workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
              },
            },
          }
        end

        vim.lsp.config(server, opts)
        vim.lsp.enable(server)
      end
    end,
  },
}
