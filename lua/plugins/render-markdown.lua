return {
	"MeanderingProgrammer/render-markdown.nvim",

	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},

	ft = { "markdown" },

	opts = {
		enabled = true,

		render_modes = {
			"n",
			"c",
			"t",
		},

		heading = {
			enabled = true,
			sign = true,
		},

		code = {
			enabled = true,
			style = "full",
		},

		bullet = {
			enabled = true,
		},

		checkbox = {
			enabled = true,
		},

		quote = {
			enabled = true,
		},

		pipe_table = {
			enabled = true,
		},

		callout = {
			enabled = true,
		},
	},
}
