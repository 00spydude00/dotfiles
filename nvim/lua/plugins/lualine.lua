-- lua/plugins/lualine.lua
return {
	-- Status line cutesy
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup()
		end
	}
}
