return {
  {
    "webhooked/kanso.nvim",
    lazy = false, -- load immediately (not lazy)
    priority = 999, -- ensure it loads before other colorschemes
    config = function()
      -- Set the Kansō variant you want:
      -- "kanso-zen" (dark heavy contrast)
      -- "kanso-ink" (balanced dark)
      -- "kanso-pearl" (light)
      vim.cmd.colorscheme("kanso-mist")
    end,
  },
}
