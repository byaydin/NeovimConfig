--- Neovim API abstraction layer.
--- Provides a centralized interface for interacting with the Neovim API.
--- Keeps API calls encapsulated in one place, making it easier to adapt
--- to future API changes without modifying the rest of the codebase.

local M = {}

--- Find the first window whose buffer name matches a Lua pattern.
--- @param pattern string Lua pattern to match against buffer names.
--- @param tab? integer Tabpage handle (defaults to the current tabpage).
--- @return integer|nil win Window ID, or nil if no match is found.
function M.win_find_by_bufname(pattern, tab)
	local windows = M.tab_get_windows(tab)

	for _, win in ipairs(windows) do
		local buf = M.win_get_buffer(win)
		local bufname = vim.api.nvim_buf_get_name(buf)

		if bufname:match(pattern) then
			return win
		end
	end

	return nil
end

--- Find the first window displaying a buffer with the specified filetype.
--- @param filetype string Filetype to match.
--- @param tab? integer Tabpage handle (defaults to the current tabpage).
--- @return integer|nil win Window ID, or nil if no matching window is found.
function M.win_find_by_filetype(filetype, tab)
	local windows = M.tab_get_windows(tab)

	for _, win in ipairs(windows) do
		local buf = M.win_get_buffer(win)

		if vim.bo[buf].filetype == filetype then
			return win
		end
	end

	return nil
end

--- Get the current window ID.
--- @return integer win Current window ID.
function M.win_get_current()
	return vim.api.nvim_get_current_win()
end

--- Set the current window.
--- @param win integer Window ID.
--- @return boolean success Whether the window was successfully selected.
function M.win_set_current(win)
	if not M.win_is_valid(win) then
		return false
	end

	vim.api.nvim_set_current_win(win)
	return true
end

--- Get the buffer displayed in a window.
--- @param win? integer Window ID (defaults to the current window).
--- @return integer buf Buffer handle.
function M.win_get_buffer(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_buf(win)
end

--- Set the buffer displayed in a window.
--- @param win? integer Window ID (defaults to the current window).
--- @param buf integer Buffer handle.
--- @return boolean success Whether the buffer was successfully set.
function M.win_set_buffer(win, buf)
	win = win or M.win_get_current()

	if not M.win_is_valid(win) then
		return false
	end

	if not M.buf_is_valid(buf) then
		return false
	end

	vim.api.nvim_win_set_buf(win, buf)
	return true
end

--- Close a window.
--- @param win? integer Window ID (defaults to the current window).
--- @param force? boolean Whether to force-close the window (defaults to true).
--- @return boolean success Whether the window was closed successfully.
function M.win_close(win, force)
	win = win or M.win_get_current()
	force = force == nil and true or force

	if not M.win_is_valid(win) then
		return false
	end

	---@diagnostic disable-next-line: param-type-mismatch
	vim.api.nvim_win_close(win, force)
	return true
end

--- Open a window.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @param enter? boolean Whether to enter the window (defaults to true).
--- @param config? table Window configuration.
--- @return integer|nil win Window ID, or nil if opening failed.
function M.win_open(buf, enter, config)
	buf = buf or M.buf_get_current()
	enter = enter == nil and true or enter

	if not M.buf_is_valid(buf) then
		return nil
	end

	config = config
		or {
			relative = "editor",
			width = 80,
			height = 20,
			row = 0,
			col = 0,
			style = "minimal",
			border = "single",
		}

	--- @diagnostic disable-next-line param-type-mismatch
	local win = vim.api.nvim_open_win(buf, enter, config)
	return win
end

--- Get the position of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @return integer[] position Row and column coordinates (0-indexed).
function M.win_get_position(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_position(win)
end

--- Get the cursor position of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @return integer[] position Cursor position {row, col}, with a 1-indexed row and 0-indexed column.
function M.win_get_cursor_position(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_cursor(win)
end

--- Set the cursor position of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @param pos integer[] Cursor position {row, col}, with a 1-indexed row and 0-indexed column.
--- @return boolean success Whether the cursor position was set successfully.
function M.win_set_cursor_position(win, pos)
	win = win or M.win_get_current()

	if not M.win_is_valid(win) then
		return false
	end

	vim.api.nvim_win_set_cursor(win, pos)
	return true
end

--- Get the width of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @return integer width Window width in columns.
function M.win_get_width(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_width(win)
end

--- Get the height of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @return integer height Window height in rows.
function M.win_get_height(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_height(win)
end

--- Set the width of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @param width integer New width.
--- @return boolean success Whether the width was set.
function M.win_set_width(win, width)
	win = win or M.win_get_current()
	if not M.win_is_valid(win) then
		return false
	end

	vim.api.nvim_win_set_width(win, width)
	return true
end

--- Set the height of a window.
--- @param win? integer Window ID (defaults to the current window).
--- @param height integer New height.
--- @return boolean success Whether the height was set.
function M.win_set_height(win, height)
	win = win or M.win_get_current()
	if not M.win_is_valid(win) then
		return false
	end

	vim.api.nvim_win_set_height(win, height)
	return true
end

--- Check whether a window is valid.
--- @param win? integer Window ID (defaults to the current window).
--- @return boolean valid Whether the window exists.
function M.win_is_valid(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_is_valid(win)
end

--- Check whether a window is currently focused.
--- @param win integer Window ID.
--- @return boolean focused Whether the window is focused.
function M.win_is_focused(win)
	return M.win_get_current() == win
end

--- Check whether a window is floating.
--- @param win? integer Window ID (defaults to the current window).
--- @return boolean floating Whether the window is floating.
function M.win_is_floating(win)
	win = win or M.win_get_current()
	return vim.api.nvim_win_get_config(win).relative ~= ""
end

--- Check whether a window displays a normal buffer.
--- @param win? integer Window ID (defaults to the current window).
--- @return boolean normal Whether the window displays a normal buffer.
function M.win_is_normal(win)
	win = win or M.win_get_current()

	if not M.win_is_valid(win) then
		return false
	end

	local buf = M.win_get_buffer(win)
	return M.buf_is_normal(buf)
end

--- Get the current tab ID.
--- @return integer tab Current tab ID.
function M.tab_get_current()
	return vim.api.nvim_get_current_tabpage()
end

--- Get all windows in a tabpage.
--- @param tab? integer Tabpage handle (defaults to the current tabpage).
--- @return integer[] windows List of window IDs.
function M.tab_get_windows(tab)
	tab = tab or M.tab_get_current()
	return vim.api.nvim_tabpage_list_wins(tab)
end

--- Get the number of windows in a tabpage.
--- @param tab? integer Tabpage handle (defaults to the current tabpage).
--- @return integer count Number of windows.
function M.tab_get_window_count(tab)
	return #M.tab_get_windows(tab)
end

--- Create a buffer.
--- @param listed? boolean Whether the buffer should appear in the buffer list (defaults to false).
--- @param scratch? boolean Whether the buffer should be a scratch buffer (defaults to true).
--- @return integer|nil buf Buffer ID, or nil if creation failed.
function M.buf_create(listed, scratch)
	listed = listed == nil and false or listed
	scratch = scratch == nil and true or scratch

	--- @diagnostic disable-next-line param-type-mismatch
	local buf = vim.api.nvim_create_buf(listed, scratch)

	if not M.buf_is_valid(buf) then
		return nil
	end

	return buf
end

--- Get the current buffer.
--- @return integer bufnr Current buffer ID.
function M.buf_get_current()
	return vim.api.nvim_get_current_buf()
end

--- Get the name of a buffer.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return string name Buffer name.
function M.buf_get_name(buf)
	buf = buf or M.buf_get_current()

	return vim.api.nvim_buf_get_name(buf)
end

--- Get the type of a buffer.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return string buftype Buffer type (e.g. "", "nofile", "help", "quickfix", "terminal").
function M.buf_get_type(buf)
	buf = buf or M.buf_get_current()

	return vim.bo[buf].buftype
end

--- Get the filetype of a buffer.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return string filetype Buffer filetype.
function M.buf_get_filetype(buf)
	buf = buf or M.buf_get_current()

	return vim.bo[buf].filetype
end

--- Get a buffer option.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @param option string Option name.
--- @return any|nil value
function M.buf_get_option(buf, option)
	buf = buf or M.buf_get_current()

	if not M.buf_is_valid(buf) then
		return nil
	end

	return vim.bo[buf][option]
end

--- Set a buffer option.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @param option string Option name.
--- @param value any Option value.
--- @return boolean success Whether the option was set successfully.
function M.buf_set_option(buf, option, value)
	buf = buf or M.buf_get_current()

	if not M.buf_is_valid(buf) then
		return false
	end

	vim.bo[buf][option] = value
	return true
end

--- Check whether a buffer is loaded.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return boolean loaded Whether the buffer is loaded.
function M.buf_is_loaded(buf)
	buf = buf or M.buf_get_current()

	return vim.api.nvim_buf_is_loaded(buf)
end

--- Check whether a buffer is listed.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return boolean listed Whether the buffer is listed.
function M.buf_is_listed(buf)
	buf = buf or M.buf_get_current()

	return vim.bo[buf].buflisted
end

--- Check whether a buffer has unsaved changes.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return boolean modified Whether the buffer has unsaved changes.
function M.buf_is_modified(buf)
	buf = buf or M.buf_get_current()

	return vim.bo[buf].modified
end

function M.buf_is_normal(buf)
	buf = buf or M.buf_get_current()

	return M.buf_get_type(buf) == ""
end

--- Check whether a buffer is valid.
--- @param buf? integer Buffer ID (defaults to the current buffer).
--- @return boolean valid Whether the buffer exists.
function M.buf_is_valid(buf)
	buf = buf or M.buf_get_current()

	return vim.api.nvim_buf_is_valid(buf)
end

--- Get all listed buffers, excluding unnamed buffers.
--- @return table[] buffers List of buffer information tables.
function M.buf_get_listed()
	local listed_buffers = vim.fn.getbufinfo({ buflisted = 1 })
	local result = {}

	for _, buf in ipairs(listed_buffers) do
		-- Skip unnamed buffers
		if buf.name ~= "" then
			table.insert(result, buf)
		end
	end

	return result
end

--- Get the most recently used listed buffer, excluding the current buffer.
--- @return integer|nil bufnr Buffer ID, or nil if no other listed buffer exists.
function M.buf_get_recently_used()
	local current_buffer = M.buf_get_current()
	local buffers = M.buf_get_listed()
	local most_recent = nil

	if M.tbl_is_empty(buffers) then
		return nil
	end

	for _, buf in ipairs(buffers) do
		if buf.bufnr ~= current_buffer then
			if not most_recent or buf.lastused > most_recent.lastused then
				most_recent = buf
			end
		end
	end

	return most_recent and most_recent.bufnr
end

--- Check whether a table is empty.
--- @param tbl? table Table to check.
--- @return boolean empty Whether the table is empty or nil.
function M.tbl_is_empty(tbl)
	return not tbl or next(tbl) == nil
end

return M
