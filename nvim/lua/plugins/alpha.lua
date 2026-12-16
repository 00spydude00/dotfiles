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
			-- startify.section.buttons.opts.position = "center"
			-- for _, item in pairs(startify.section.top_buttons.val) do
			-- 	item.opts.position = "center"
			-- end
			-- for _, item in pairs(startify.section.bottom_buttons.val) do
			-- 	item.opts.position = "center"
			-- end
			-- for _, item in pairs(startify.section.middle_buttons.val) do
			-- 	item.opts.position = "center"
			-- end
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
			dashboard.section.buttons.val = {
				dashboard.button("o", " New File", "<cmd>ene<CR>"),
				dashboard.button("p", " Open File", "<cmd>Telescope find_files<CR>"),
				dashboard.button("r", " Recent", "<cmd>Telescope oldfiles<CR>"),
				dashboard.button("q", " Quit", "<cmd>qa<CR>"),
			}
			require("alpha").setup(
				dashboard.config
			)
		end,
	},
}
