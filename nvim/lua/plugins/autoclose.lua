-- lua/plugins/autoclose.lua
return {
	-- Auto-close pairs
	{
		"m4xshen/autoclose.nvim",
		event = "InsertEnter",
		config = function()
			require("autoclose").setup()
		end,
	}
}
