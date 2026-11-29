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
        -- Web Development
        "ts_ls",                 -- JavaScript / TypeScript
        "html",                  -- HTML
        "cssls",                 -- CSS
        "tailwindcss",           -- Tailwind CSS
        "eslint",                -- JavaScript / TypeScript linting
        "emmet_language_server", -- HTML / CSS abbreviations

        -- Data & Configuration
        "jsonls", -- JSON / JSONC
        "yamlls", -- YAML
        "taplo",  -- TOML

        -- Programming Languages
        "lua_ls",       -- Lua
        "clangd",       -- C / C++
        "pyright",      -- Python
        "gopls",        -- Go
        "intelephense", -- PHP

        -- Shell
        "bashls", -- Bash

        -- Database
        "sqlls", -- SQL

        -- DevOps & Infrastructure
        "dockerls", -- Docker

        -- Documentation
        "marksman", -- Markdown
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
