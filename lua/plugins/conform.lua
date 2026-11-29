return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },

  keys = {
    {
      "<leader>=",
      function()
        require("conform").format()
      end,
      desc = "Format Buffer",
    },
  },

  opts = {
    -- Map of filetype to formatters
    formatters_by_ft = {
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
      sh = { "shfmt" },
    },

    -- Set this to change the default values when calling conform.format()
    -- This will also affect the default values for format_on_save/format_after_save
    default_format_opts = {
      lsp_format = "fallback",
    },

    format_on_save = {
      timeout_ms = 500,
    },

    notify_on_error = true,
    notify_no_formatters = true,
  },
}
