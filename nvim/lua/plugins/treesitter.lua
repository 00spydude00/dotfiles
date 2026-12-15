-- lua/plugins/treesitter
return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"c",
					"lua",
					"vim",
					"vimdoc",
					"javascript",
					"html",
					"rust",
					"css",
					"python"
				},
				sync_install = false,
				highlight = { enable = true },
				indent = {
					enable = true,
					disable = { "c" },
				},
			})
		end
	}
}
