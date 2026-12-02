return {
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
}
