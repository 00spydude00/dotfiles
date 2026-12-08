-- LSP capabilities (unchanged conceptually)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

-- ====================
-- Python (pyright)
-- ====================
vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },

  capabilities = capabilities,
})

vim.lsp.enable("pyright")

-- ====================
-- Rust (rust-analyzer)
-- ====================
vim.lsp.config("rust_analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", ".git" },

  capabilities = capabilities,

  settings = {
    ["rust-analyzer"] = {
      cargo = { allFeatures = true },
      checkOnSave = {
        command = "clippy",
      },
    },
  },
})

vim.lsp.enable("rust_analyzer")

-- ====================
-- Go (GoPls)
-- ====================
vim.lsp.config("gopls", {
	cmd = { "gopls" },
	filetypes = { "go" },
	root_markers = { "go.mod", "go.sum" },

	capabilities = capabilities,
})

vim.lsp.enable("gopls")

vim.lsp.config("clangd", {
	cmd = { "clangd" },
	filetypes = { "c" },
	root_markers = { "CMake", "Make" },
	capabilities = capabilities,
})

vim.lsp.enable("clangd")
