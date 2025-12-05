local M = {}

function M.open(height, width)
  local ToggleTerm = require("toggleterm.terminal").Terminal

  height = height or math.floor(vim.o.lines * 0.70) -- 70% height
  width = width or vim.o.columns -- 100% width

  if not M.term then
    M.term = ToggleTerm:new({
      direction = "float",
      float_opts = {
        border = "rounded",
        width = width,
        height = height,
        row = vim.o.lines - height - 2, -- bottom position
        col = math.floor((vim.o.columns - width) / 2),
      },
      on_open = function(t)
        vim.cmd("startinsert") -- auto insert mode
      end,
      on_close = function(t)
        vim.cmd("stopinsert")
      end,
    })
  end

  M.term:toggle()
end

return M
