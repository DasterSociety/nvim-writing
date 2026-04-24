return {
	"folke/twilight.nvim",
	cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
	opts = {
		dimming = {
			alpha = 0.25, -- amount of dimming (0=fully dark, 1=no dimming)
			color = { "Normal", "#ffffff" },
			term_bg = "#000000",
			inactive = false,
		},
		context = 5, -- lines above and below the cursor
		treesitter = false,
		expand = {
			-- LaTeX
			"generic_environment",
			"text_mode",
			-- Markdown
			"paragraph",
			"fenced_code_block",
			-- Typst
			"paragraph",
			-- fallback for code
			"function",
			"method",
		},
	},
}
