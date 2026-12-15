-- lua/plugins/oil.lua
return {
	{
		"stevearc/oil.nvim",
		dependencies = "nvim-tree/nvim-web-devicons",
		lazy = false,
		config = function()
			require("oil").setup({
				view_options = {
					show_hidden = true
				}
			})
		end
	}
}
