return {
	{
		"nvim-mini/mini.pick",
		version = false,
		config = function()
			local pick = require("mini.pick")

			pick.setup({
				window = {
					config = function()
						return {
							height = 10,
							width = math.floor(vim.o.columns * 0.25),
							border = "none",
						}
					end,
				},

				options = {
					use_cache = true,
				},

				source = {
					show = pick.default_show,
				},
			})

			local map = require("utils.mapping").set

			map("n", "<leader>ff", function()
				pick.builtin.files()
			end, { desc = "Find Files" })

			map("n", "<leader>fg", function()
				pick.builtin.grep_live()
			end, { desc = "Live Grep" })

			map("n", "<leader>fb", function()
				pick.builtin.buffers()
			end, { desc = "Buffers" })

			map("n", "<leader>fh", function()
				pick.builtin.help()
			end, { desc = "Help Tags" })
		end,
	},

	{
		"nvim-tree/nvim-tree.lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},

		-- Disable netrw before NvimTree loads to prevent conflicts
		init = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
		end,

		opts = {
			view = {
				width = math.floor(vim.o.columns * 0.25),
			},
		},

		config = function(_, opts)
			--- Setup NvimTree with the provided options
			--- @diagnostic disable-next-line: different-requires
			require("nvim-tree").setup(opts)

			-- keymaps
			local map = require("utils.mapping").set

			map("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree" })
		end,
	},
}
