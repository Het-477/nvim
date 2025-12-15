return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false, -- load immediately
    priority = 1000, -- load before other colorschemes
    config = function()
      -- Optional: first load setup
      require("kanagawa").setup({
        -- You can customize settings if you want
        transparent = false,
        dimInactive = false,
      })
      -- Then apply the colorscheme
      vim.cmd("colorscheme kanagawa")
    end,
  },
}
