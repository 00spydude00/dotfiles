-- lua/plugins/plugins.lua
return {
  -- Colorscheme
  {
    -- "oxfist/night-owl.nvim",
	"catppuccin/nvim",
	name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({flavor = "frappe"})
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Telescope
  {
    "nvim-telescope/telescope.nvim", tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = {
            "Unity/",
            "go/",
          },
        },
      })
    end,
  },

  -- Obsidian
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
        },
      },
    },
  },

  -- Treesitter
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
  },

  -- LSP Config
  { "neovim/nvim-lspconfig" },

  -- CMP and Snippets
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "L3MON4D3/LuaSnip" },
  { "saadparwaiz1/cmp_luasnip" },
  { "onsails/lspkind.nvim" },

  -- Auto-close pairs
  {
    "m4xshen/autoclose.nvim",
    event = "InsertEnter",
    config = function()
      require("autoclose").setup()
    end,
  },
  -- Status line cutesy
  {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
	  require("lualine").setup()
	end,
  },
}
