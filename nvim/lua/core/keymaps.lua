-- lua/core/keymaps.lua
vim.keymap.set("n", "<leader>p", function()
  require("telescope.builtin").find_files()
end, { desc = "Find Files" })

vim.keymap.set("n", ";", ":", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { noremap = true, silent = true })
vim.keymap.set("n", "<CR>", "<cmd>:terminal<CR>", { noremap = true, silent = true, desc = "open terminal" })
