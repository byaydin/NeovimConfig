return {
  "nvzone/floaterm",
  dependencies = "nvzone/volt",
  opts = {
    border = false,
    size = { h = 60, w = 70 },
    mappings = { sidebar = nil, term = nil },
    terminals = {
      { name = "Terminal" },
    },
  },
  config = function()
    local map = require("utils.mapping").set

    -- Toggle floating terminal
    map({ "n", "t" }, "<C-.>", "<cmd>FloatermToggle<cr>", { desc = "Toggle Terminal" })
  end
}
