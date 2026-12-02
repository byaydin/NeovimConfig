local M = {}

local api = require("utils.api")
local map = require("utils.mapping").set

local state = {
	buf = nil,
	win = nil,
}

local function get_win_config()
	local tree_win = api.win_find_by_filetype("NvimTree")

	if tree_win then
		local tree_width = api.win_get_width(tree_win)
		local tree_height = api.win_get_height(tree_win)
		local tree_pos = api.win_get_position(tree_win)
		local tree_col = tree_pos[2]

		return {
			relative = "win",
			win = tree_win,
			row = 0,
			col = tree_width,
			width = math.max(1, vim.o.columns - tree_col - tree_width),
			height = tree_height,
			style = "minimal",
			border = "none",
		}
	end

	-- Fallback to fullscreen if NvimTree is closed
	return {
		relative = "editor",
		row = 0,
		col = 0,
		width = vim.o.columns,
		height = vim.o.lines - vim.o.cmdheight,
		style = "minimal",
		border = "none",
	}
end

function M.toggle()
	if state.win and api.win_is_valid(state.win) then
		api.win_close(state.win)
		state.win = nil
		return
	end

	if not state.buf or not api.buf_is_valid(state.buf) then
		state.buf = api.buf_create()
		vim.bo[state.buf].bufhidden = "hide"

		vim.api.nvim_create_autocmd("TermClose", {
			buffer = state.buf,
			callback = function()
				state.buf = nil
				state.win = nil
			end,
		})
	end

	state.win = api.win_open(state.buf, true, get_win_config())

	vim.wo[state.win].winhighlight = "Normal:Normal,NormalFloat:Normal"
	vim.wo[state.win].winblend = 0

	if vim.bo[state.buf].buftype ~= "terminal" then
		vim.fn.jobstart(vim.o.shell, {
			term = true,
		})
	end

	vim.cmd("startinsert")
end

vim.api.nvim_create_user_command("FloatermToggle", M.toggle, {})

map({ "n", "t" }, "<C-.>", "<cmd>FloatermToggle<cr>", {
	desc = "Toggle Terminal",
})

return M
