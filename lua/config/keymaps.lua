-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

-- Primary: Ctrl + ` (try this)
map({ "n" or "i", "t" }, "<C-q>", function()
  require("utils.floating_term").open()
end, { silent = true, desc = "Toggle Floating Terminal" })

-- Fallbacks: if Ctrl+` doesn't work on your terminal, use these:
map({ "n", "t" }, "<F12>", function()
  require("utils.floating_term").open()
end, { silent = true, desc = "Toggle Floating Terminal (F12 fallback)" })

-- Another safe fallback using leader+t
map("n", "<leader>tt", function()
  require("utils.floating_term").open()
end, { silent = true, desc = "Toggle Floating Terminal (leader)" })

-- Insert mode movement
-- vim.keymap.del("n", "K")
vim.keymap.set("i", "<C-h>", "<Left>")
vim.keymap.set("i", "<C-j>", "<Down>")
vim.keymap.set("i", "<C-k>", "<Up>")
vim.keymap.set("i", "<C-l>", "<Right>")
