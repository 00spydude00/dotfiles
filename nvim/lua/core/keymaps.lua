-- lua/core/keymaps.lua
vim.keymap.set("n", "<leader>p", function()
  require("telescope.builtin").find_files()
end, { desc = "Find Files" })

vim.keymap.set("n", "<C-Space>", "<C-w>") -- alias for ctrl + w
vim.keymap.set("n", "<S-h>", "<C-w>h")
vim.keymap.set("n", "<S-j>", "<C-w>j")
vim.keymap.set("n", "<S-k>", "<C-w>k")
vim.keymap.set("n", "<S-l>", "<C-w>l")
vim.keymap.set("n", "<leader>v", "<C-w>v")
vim.keymap.set("n", "<leader>s", "<C-w>s")

vim.keymap.set("n", "<leader>q", "<cmd>Alpha<CR>")
vim.keymap.set("n", "<leader>.", "<cmd>Oil<CR>")

vim.keymap.set("t", "<esc>", [[<C-\><C-n>]])
vim.keymap.set("n", ";", ":", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { noremap = true, silent = true })
vim.keymap.set("n", "<leader><CR>", "<cmd>:terminal<CR>", { noremap = true, silent = true, desc = "open terminal" })
