return {
	{
		"nvim-mini/mini.animate",
		version = false,
		event = "VeryLazy",
		config = function()
			local animate = require("mini.animate")

			animate.setup({
				cursor = {
					enable = true,
					timing = animate.gen_timing.linear({
						duration = 80,
						unit = "total",
					}),
				},

				scroll = {
					enable = true,
					timing = animate.gen_timing.linear({
						duration = 120,
						unit = "total",
					}),
				},

				resize = {
					enable = true,
					timing = animate.gen_timing.linear({
						duration = 100,
						unit = "total",
					}),
				},

				open = {
					enable = true,
					timing = animate.gen_timing.linear({
						duration = 100,
						unit = "total",
					}),
				},

				close = {
					enable = true,
					timing = animate.gen_timing.linear({
						duration = 100,
						unit = "total",
					}),
				},
			})
		end,
	},
}
