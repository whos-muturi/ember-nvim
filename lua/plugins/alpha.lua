return {
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			-- EMBER cyber logo
			dashboard.section.header.val = {
				"███████╗███╗   ███╗██████╗ ███████╗██████╗ ",
				"██╔════╝████╗ ████║██╔══██╗██╔════╝██╔══██╗",
				"█████╗  ██╔████╔██║██████╔╝█████╗  ██████╔╝",
				"██╔══╝  ██║╚██╔╝██║██╔══██╗██╔══╝  ██╔══██╗",
				"███████╗██║ ╚═╝ ██║██████╔╝███████╗██║  ██║",
				"╚══════╝╚═╝     ╚═╝╚═════╝ ╚══════╝╚═╝  ╚═╝",
				"",
				"        [ ENGINEERING LABORATORY ]",
				"        [ SYSTEM INITIALIZED     ]",
			}

			-- Dashboard shortcuts
			dashboard.section.buttons.val = {
				dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
				dashboard.button("g", "  Search text", ":Telescope live_grep<CR>"),
				dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
				dashboard.button("e", "  File explorer", ":NvimTreeToggle<CR>"),
				dashboard.button("c", "  Edit config", ":edit $MYVIMRC<CR>"),
				dashboard.button("q", "  Quit Neovim", ":qa<CR>"),
			}

			dashboard.section.footer.val = {
				"EMBER // DEVELOPER WORKSTATION",
				"BUILD. EXPLORE. ENGINEER.",
			}

			-- EMBER colors
			vim.api.nvim_set_hl(0, "AlphaHeader", {
				fg = "#e85d04",
				bold = true,
			})

			vim.api.nvim_set_hl(0, "AlphaButtons", {
				fg = "#f3e5d8",
			})

			vim.api.nvim_set_hl(0, "AlphaShortcut", {
				fg = "#d62828",
				bold = true,
			})

			vim.api.nvim_set_hl(0, "AlphaFooter", {
				fg = "#f48c06",
				italic = true,
			})

			dashboard.section.header.opts.hl = "AlphaHeader"
			dashboard.section.buttons.opts.hl = "AlphaButtons"
			dashboard.section.buttons.opts.hl_shortcut = "AlphaShortcut"
			dashboard.section.footer.opts.hl = "AlphaFooter"

			-- Compact layout
			dashboard.config.layout = {
				{ type = "padding", val = 2 },
				dashboard.section.header,
				{ type = "padding", val = 1 },
				dashboard.section.buttons,
				{ type = "padding", val = 1 },
				dashboard.section.footer,
			}

			alpha.setup(dashboard.config)
		end,
	},
}
