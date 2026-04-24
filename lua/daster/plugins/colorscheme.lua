return {
	-- TOKYONIGHT Colorscheme:
	{
		"folke/tokyonight.nvim",
		priority = 1000, -- make sure to load this before all the other start plugins
		lazy = false,
		config = function()
			local transparent = true
			require("tokyonight").setup({
				style = "storm",
				transparent = transparent,
				styles = {
					sidebars = transparent and "transparent" or "dark",
					floats = transparent and "transparent" or "dark",
				},
				on_colors = function(colors)
					colors.bg_dark = transparent and colors.none
					colors.bg_float = transparent and colors.none
				end,
			})
			end,
	},
	-- KANAGAWA Colorscheme
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		lazy = false,
		config = function()
			local transparent = true
			require("kanagawa").setup({
				theme = "dragon",
				transparent = transparent,
				styles = {
					sidebars = transparent and "transparent" or "dark",
					floats = transparent and "transparent" or "dark",
				},
			})
			end,
	},
	-- CATPPUCCIN Colorscheme:
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		lazy = false,
		config = function()
			local transparent = true
			require("catppuccin").setup({
				flavour = "mocha",
				transparent_background = transparent,
				styles = {
					sidebars = transparent and "transparent" or "dark",
					floats = transparent and "transparent" or "dark",
				},
				custom_highlights = function(colors)
					return {
						CursorLine = { bg = "NONE" },
						CursorLineNr = { fg = colors.peach, bold = true },
					}
				end,
			})
			end,
	},
}
