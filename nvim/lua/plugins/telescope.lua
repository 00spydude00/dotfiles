-- lua/plugins/telescope.lua
return {
	{
		"nvim-telescope/telescope.nvim", tag = "0.1.8",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").setup({
				defaults = {
					file_ignore_patterns = {
						"Unity/",
						"go/",
						"bin/",
						"env/"
					},
				},
			})
		end,
	}
}
