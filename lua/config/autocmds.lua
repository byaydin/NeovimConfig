local augroups = require("config.augroups")
local api = require("utils.api")
local storage = require("utils.storage")

-- Highlight Text On Yank
vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	group = augroups.yank_highlight,
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Auto-save when leaving a buffer or losing focus
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
	pattern = "*",
	callback = function()
		if api.buf_is_modified() and api.buf_is_normal() then
			vim.cmd("silent! write")
		end
	end,
	desc = "Auto save buffers",
})

-- Save cursor position when leaving a buffer
vim.api.nvim_create_autocmd("BufLeave", {
	callback = function()
		local buf = api.buf_get_current()
		local pos = api.win_get_cursor_position()

		storage.set("cursor_" .. buf, pos)
	end,
})

-- Automatically handle NvimTree when quitting a window
vim.api.nvim_create_autocmd("QuitPre", {
	group = augroups.nvim_tree,
	callback = function()
		local current_window = api.win_get_current()
		local window_count = api.tab_get_window_count()
		local nvim_tree_win = api.win_find_by_filetype("NvimTree")

		-- Exit if NvimTree is not open or is the current window
		if not nvim_tree_win or current_window == nvim_tree_win then
			return
		end

		-- Only handle the case where NvimTree and one editing window remain
		if window_count ~= 2 then
			return
		end

		-- Close the current tabpage if other tabpages exist;
		-- otherwise, close NvimTree
		if #vim.api.nvim_list_tabpages() > 1 then
			vim.cmd("tabclose")
		else
			api.win_close(nvim_tree_win)
		end
	end,
})

-- Handle NvimTree resizing
local function resize_nvim_tree()
	local min_width = math.floor(vim.o.columns * 0.25)
	local max_width = math.floor(vim.o.columns * 0.40)
	local nvim_tree_win = api.win_find_by_filetype("NvimTree")

	-- If NvimTree is not open
	if not nvim_tree_win then
		return
	end

	-- If NvimTree is the only window
	if api.tab_get_window_count() == 1 then
		local unnamed_buf

		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if api.buf_is_valid(buf) and api.buf_get_name(buf) == "" and api.buf_is_normal(buf) then
				unnamed_buf = buf
				break
			end
		end

		if unnamed_buf then
			vim.cmd("vsplit")
			api.win_set_buffer(api.win_get_current(), unnamed_buf)
		else
			vim.cmd("vnew")
		end

		api.win_set_width(nvim_tree_win, min_width)
		return
	end

	local width = api.win_get_width(nvim_tree_win)
	local target_width = math.max(min_width, math.min(width, max_width))

	if width ~= target_width then
		api.win_set_width(nvim_tree_win, target_width)
	end
end

-- Ensures that NvimTree never becomes smaller than its minimum width.
vim.api.nvim_create_autocmd({ "WinResized", "BufDelete" }, {
	group = augroups.nvim_tree,
	callback = function()
		vim.schedule(resize_nvim_tree)
	end,
})

-- Automatically switch to the recently used buffer when a buffer is deleted
vim.api.nvim_create_autocmd("BufDelete", {
	callback = function()
		vim.schedule(function()
			local current_win = api.win_get_current()

			-- get recently used buffer
			local recent_buf = api.buf_get_recently_used()
			if not recent_buf then
				return
			end

			-- attach recent buffer to the current window
			api.win_set_buffer(current_win, recent_buf)

			-- set cursor position
			local cursor_pos = storage.get("cursor_" .. recent_buf)
			if cursor_pos then
				api.win_set_cursor_position(current_win, cursor_pos)
			end
		end)
	end,
})

-- Apply custom highlights
local function set_custom_highlights()
	local bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
	local fg = vim.api.nvim_get_hl(0, { name = "Normal" }).fg

	if bg then
		-- NvimTree window
		vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", {
			fg = bg,
			bg = bg,
		})

		-- Which-key window
		vim.api.nvim_set_hl(0, "WhichKeyNormal", {
			bg = bg,
		})

		vim.api.nvim_set_hl(0, "WhichKeyBorder", {
			bg = bg,
			fg = fg,
		})
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = augroups.colorscheme,
	callback = set_custom_highlights,
})

-- Apply to the currently active colorscheme
set_custom_highlights()
