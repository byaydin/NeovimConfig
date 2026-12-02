return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern",

			delay = 300,

			-- Minimal appearance
			icons = {
				mappings = false,
				breadcrumb = "",
				separator = " ",
				group = "",
			},

			-- Compact layout
			layout = {
				width = {
					min = 15,
					max = 35,
				},
				spacing = 1,
				align = "left",
			},

			-- Window position and appearance
			win = {
				no_overlap = false,

				width = 30,
				height = {
					min = 1,
					max = 12,
				},

				col = math.huge,
				border = "rounded",
				padding = { 0, 1 },
				title = false,
				title_pos = "left",

				wo = {
					winblend = 0,
					winhighlight = "Normal:WhichKeyNormal,FloatBorder:WhichKeyBorder",
				},
			},

			-- Less visual clutter
			show_help = false,
			show_keys = false,

			-- Disable unnecessary built-in visual elements
			plugins = {
				marks = false,
				registers = false,
				spelling = {
					enabled = false,
				},
				presets = {
					operators = true,
					motions = true,
					text_objects = true,
					windows = true,
					nav = true,
					z = true,
					g = true,
				},
			},
		},

		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},

	{
		"nvim-mini/mini.input",
		version = false,
		config = function()
			require("mini.input").setup()
		end,
	},

	{
		"nvim-mini/mini.statusline",
		version = false,
		config = function()
			require("mini.statusline").setup()
		end,
	},
}
