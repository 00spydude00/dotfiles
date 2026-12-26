return {
  -- homescreen thingy
	{
		"goolord/alpha-nvim",
		dependencies = { 'nvim-tree/nvim-web-devicons' },
		text = { 
			type = "text",
		},
		config = function()
			local dashboard = require("alpha.themes.dashboard")
			-- dashboard.file_icons.provider = "devicons"
			dashboard.section.header.opts.position = "center"
			dashboard.section.header.val = {
				[[      ___                                     ___     ]],
				[[     /\  \          ___                      /\  \    ]],
				[[     \:\  \        /\  \        ___         |::\  \   ]],
				[[      \:\  \       \:\  \      /\__\        |:|:\  \  ]],
				[[  _____\:\  \       \:\  \    /:/__/      __|:|\:\  \ ]],
				[[ /::::::::\__\  ___  \:\__\  /::\  \     /::::|_\:\__\]],
				[[ \:\~~\~~\/__/ /\  \ |:|  |  \/\:\  \__  \:\~~\  \/__/]],
				[[  \:\  \       \:\  \|:|  |   ~~\:\/\__\  \:\  \      ]],
				[[   \:\  \       \:\__|:|__|      \::/  /   \:\  \     ]],
				[[    \:\__\       \::::/__/       /:/  /     \:\__\    ]],
				[[     \/__/        ~~~~           \/__/       \/__/    ]],
			}
			dashboard.section.header.opts.hl = "AlphaHeader"
			dashboard.section.buttons.val = {
				dashboard.button("o", "New File", "<cmd>ene<CR>"),
				dashboard.button("p", "Open File", "<cmd>Telescope find_files<CR>"),
				dashboard.button("r", "Recent", "<cmd>Telescope oldfiles<CR>"),
				dashboard.button("n", "Notes", "<cmd>Neorg workspace notes<CR>"),
				dashboard.button("q", "Quit", "<cmd>q<CR>"),
			}
			require("alpha").setup(
				dashboard.config
			)
		end,
	},
}
