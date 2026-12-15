-- lua/plugins/obsidian.lua
return {
	{
		"epwalsh/obsidian.nvim",
		version = "*",
		lazy = true,
		ft = "markdown",
		opts = {
			workspaces = {
				{
					name = "Everything",
					path = "~/notes/Everything (again)",
				}
			}
		}
	}
}
