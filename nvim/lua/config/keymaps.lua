-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open diagnostic float (focusable) so you can copy error messages
vim.keymap.set("n", "<leader>d", function()
  vim.diagnostic.open_float({ focus = true })
end, { desc = "Open diagnostic float (focusable)" })
