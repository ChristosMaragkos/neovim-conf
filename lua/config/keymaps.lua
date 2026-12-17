-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- <leader>mc -> Multicursor Clear
vim.keymap.set("n", "<leader>mc", function()
	local mcns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, mcns, 0, -1)
end, { desc = "Clear Multicursors" })
