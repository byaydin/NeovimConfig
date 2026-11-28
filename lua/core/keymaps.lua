local map = require("utils.mapping").set

-- General Keymaps
-- Clear search highlights
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlights" })

-- Save and reload Neovim configuration
map("n", "<leader>`", "<cmd>update<CR><cmd>source $MYVIMRC<CR>", { desc = "Save And Reload Config" })

-- Move to the start and end of the current line
map("n", "H", "^", { desc = "Jump To Line Start" })
map("n", "L", "$", { desc = "Jump To Line End" })

-- Navigate search results and keep the cursor centered
map("n", "n", "nzz", { desc = "Next Search Centered" })
map("n", "N", "Nzz", { desc = "Previous Search Centered" })

-- Toggle floating terminal
map({ "n", "t" }, "<C-.>", "<cmd>FloatermToggle<CR>", { desc = "Toggle Terminal" })

-- Exit terminal mode and return to normal mode
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode" })


-- Text Editing Keymaps
-- Indent the current line
map("n", "<", "<<", { desc = "Indent Line Left" })
map("n", ">", ">>", { desc = "Indent Line Right" })

-- Indent visual selections and keep them selected
map("v", "<", "<gv", { desc = "Indent Selection Left" })
map("v", ">", ">gv", { desc = "Indent Selection Right" })

-- Paste and automatically re-indent the pasted text
map({ "n", "x" }, "p", "p`[v`]=`]", { desc = "Paste & Auto Indent" })

-- File Operations
-- Save the current buffer
map("n", "<leader>w", "<cmd>update<CR>", { desc = "Save Buffer" })
map("n", "<C-s>", "<cmd>update<CR>", { desc = "Save Buffer" })

-- Save all open buffers
map("n", "<leader>W", "<cmd>wa<CR>", { desc = "Save All Buffers" })
map("n", "<C-S-s>", "<cmd>wa<CR>", { desc = "Save All Buffers" })

-- Save and quit the current window
map("n", "<leader>x", "<cmd>update<CR><cmd>q<CR>", { desc = "Save And Quit Window" })

-- Save all buffers and quit Neovim
map("n", "<leader>X", "<cmd>wa<CR><cmd>qa<CR>", { desc = "Save And Quit All Windows" })

-- Quit the current window
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit Window" })

-- Quit all windows
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit All Windows" })

-- Rename current file
map("n", "<leader>rf", function()
  vim.ui.input({ prompt = "New file name: ", default = vim.fn.expand("%:t") }, function(name)
    if name and name ~= "" then
      vim.cmd("saveas " .. vim.fn.fnameescape(name))
    end
  end)
end, { desc = "Rename File" })


-- Window Management
-- Split the current window horizontally or vertically
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Horizontal Split" })
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Vertical Split" })

-- Navigate between windows
map("n", "<C-h>", "<C-w>h", { desc = "Move To Left Window" })
map("n", "<C-Left>", "<C-w>h", { desc = "Move To Left Window" })

map("n", "<C-l>", "<C-w>l", { desc = "Move To Right Window" })
map("n", "<C-Right>", "<C-w>l", { desc = "Move To Right Window" })

map("n", "<C-j>", "<C-w>j", { desc = "Move To Lower Window" })
map("n", "<C-Down>", "<C-w>j", { desc = "Move To Lower Window" })

map("n", "<C-k>", "<C-w>k", { desc = "Move To Upper Window" })
map("n", "<C-Up>", "<C-w>k", { desc = "Move To Upper Window" })

-- Window resizing keymaps
local windows = require("utils.windows")

-- Resize window narrower
map("n", "<C-S-h>", function()
  windows.resize_horizontal(-2)
end, { desc = "Resize Window Narrower" })

map("n", "<C-S-Left>", function()
  windows.resize_horizontal(-2)
end, { desc = "Resize Window Narrower" })

-- Resize window wider
map("n", "<C-S-l>", function()
  windows.resize_horizontal(2)
end, { desc = "Resize Window Wider" })

map("n", "<C-S-Right>", function()
  windows.resize_horizontal(2)
end, { desc = "Resize Window Wider" })

-- Resize window shorter
map("n", "<C-S-j>", function()
  windows.resize_vertical(-2)
end, { desc = "Resize Window Shorter" })

map("n", "<C-S-Down>", function()
  windows.resize_vertical(-2)
end, { desc = "Resize Window Shorter" })

-- Resize window taller
map("n", "<C-S-k>", function()
  windows.resize_vertical(2)
end, { desc = "Resize Window Taller" })

map("n", "<C-S-Up>", function()
  windows.resize_vertical(2)
end, { desc = "Resize Window Taller" })


-- Buffers
-- Navigate between buffers
map("n", "<leader>bn", "<cmd>bnext<CR>", { desc = "Next Buffer" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next Buffer" })

map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous Buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous Buffer" })

-- Delete the current buffer
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Delete Buffer" })


-- Tabs
-- Navigate between tabs
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Next Tab" })
map("n", "]t", "<cmd>tabnext<CR>", { desc = "Next Tab" })

map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Previous Tab" })
map("n", "[t", "<cmd>tabprevious<CR>", { desc = "Previous Tab" })

-- Create and close tabs
map("n", "<leader>te", "<cmd>tabnew<CR>", { desc = "New Tab" })
map("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Close Tab" })


-- LSP Keymaps
-- Navigation
map("n", "gd", vim.lsp.buf.definition, { desc = "LSP: Go To Definition" })
map("n", "gD", vim.lsp.buf.declaration, { desc = "LSP: Go To Declaration" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "LSP: Go To Implementation" })
map("n", "gy", vim.lsp.buf.type_definition, { desc = "LSP: Go To Type Definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "LSP: Go To References" })

-- Symbols
map("n", "<leader>ls", vim.lsp.buf.document_symbol, { desc = "LSP: Document Symbols" })
map("n", "<leader>lS", vim.lsp.buf.workspace_symbol, { desc = "LSP: Workspace Symbols" })

-- Diagnostics
map("n", "<leader>ld", vim.diagnostic.setloclist, { desc = "LSP: Document Diagnostics" })
map("n", "<leader>lw", vim.diagnostic.setqflist, { desc = "LSP: Workspace Diagnostics" })

-- Hover documentation
map("n", "K", vim.lsp.buf.hover, { desc = "LSP: Hover" })

-- Refactoring and code actions
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "LSP: Rename Symbol" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP: Code Action" })

-- Format current buffer
map("n", "<leader>=", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "LSP: Format Buffer" })

-- Call hierarchy
map("n", "<leader>ic", vim.lsp.buf.incoming_calls, { desc = "LSP: Incoming Calls" })
map("n", "<leader>oc", vim.lsp.buf.outgoing_calls, { desc = "LSP: Outgoing Calls" })
