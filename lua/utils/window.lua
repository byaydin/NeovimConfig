--- Window resizing utilities.
--- Provides functions to resize the current window horizontally and vertically,
--- adjusting neighboring windows when necessary to maintain the editor layout.

local M = {}

local api = require("utils.api")

--- Resize the current window horizontally.
--- Positive values expand the window to the right; negative values expand it to the left.
--- @param amount integer Number of columns to resize by.
--- @return nil
function M.resize_horizontal(amount)
	if amount == 0 then
		return
	end

	local window_col = api.win_get_position()[2]
	local window_width = api.win_get_width()
	local screen_width = vim.o.columns

	-- Window is at the left of the screen
	if window_col == 0 then
		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd>")
		else
			vim.cmd(math.abs(amount) .. "wincmd<")
		end

	-- Window is at the rigth of the screen
	elseif window_col + window_width == screen_width then
		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd<")
		else
			vim.cmd(math.abs(amount) .. "wincmd>")
		end

	-- Window is somewhere in the middle (has neighbors left and right)
	else
		local current_window = api.win_get_current()

		-- Get the left neighbor (if any)
		local left_nr = vim.fn.winnr("h")
		if left_nr == 0 then
			return
		end

		local left_win = vim.fn.win_getid(left_nr)

		-- Resize relative to the left neighbor
		api.win_set_current(left_win)

		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd>")
		else
			vim.cmd(math.abs(amount) .. "wincmd<")
		end

		api.win_set_current(current_window)
	end
end

--- Resize the current window vertically.
--- Positive values expand the window upward; negative values expand it downward.
--- @param amount integer Number of rows to resize by.
--- @return nil
function M.resize_vertical(amount)
	if amount == 0 then
		return
	end

	local window_row = api.win_get_position()[1]
	local window_height = api.win_get_height()
	local screen_height = vim.o.lines

	-- Window is at the top of the screen
	if window_row == 0 then
		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd-")
		else
			vim.cmd(math.abs(amount) .. "wincmd+")
		end

	-- Window is at the bottom of the screen
	elseif window_row + window_height == screen_height then
		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd+")
		else
			vim.cmd(math.abs(amount) .. "wincmd-")
		end

	-- Window is somewhere in the middle (has neighbors above and below)
	else
		local current_window = api.win_get_current()

		-- Get the bottom neighbor (if any)
		local bottom_nr = vim.fn.winnr("j")
		if bottom_nr == 0 then
			return
		end

		local bottom_win = vim.fn.win_getid(bottom_nr)

		-- Resize relative to the bottom neighbor
		api.win_set_current(bottom_win)

		if amount > 0 then
			vim.cmd(math.abs(amount) .. "wincmd+")
		else
			vim.cmd(math.abs(amount) .. "wincmd-")
		end

		api.win_set_current(current_window)
	end
end

return M
