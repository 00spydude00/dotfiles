-- lua/plugins/colorscheme.lua
return {
	{
		-- "oxfist/night-owl.nvim",
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			-- require("catppuccin").setup({flavor = "frappe"})
			require("catppuccin").setup()
			vim.cmd.colorscheme("catppuccin")
		end,
	}
}

