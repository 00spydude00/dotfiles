vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.g.neovide_scale_factor = 1.3
-- vim.g.neovide_opacity = 0.9
vim.g.neovide_normal_opacity = 0.5
vim.o.guifont = "JetbrainsMono Nerd Font"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.conceallevel = 1
vim.opt.clipboard = "unnamedplus"
vim.opt.cindent = true;
vim.cmd("set number")
vim.cmd("set relativenumber")
vim.cmd("set nowrap")

if not vim.tbl_islist then
	vim.tbl_islist = vim.islist
end

vim.opt.signcolumn = "yes"

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  update_in_insert = false,
  underline = true,
})

vim.fn.sign_define("LspDiagnosticsSignError", { text = "", texthl = "LspDiagnosticsDefaultError" })
vim.fn.sign_define("LspDiagnosticsSignWarning", { text = "", texthl = "LspDiagnosticsDefaultWarning" })
vim.fn.sign_define("LspDiagnosticsSignInformation", { text = "", texthl = "LspDiagnosticsDefaultInformation" })
vim.fn.sign_define("LspDiagnosticsSignHint", { text = "", texthl = "LspDiagnosticsDefaultHint" })

require("vim._core.ui2").enable()
