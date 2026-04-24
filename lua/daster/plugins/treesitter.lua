return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	dependencies = {
		"windwp/nvim-ts-autotag",
	},
	config = function()
		local ok, treesitter = pcall(require, "nvim-treesitter.configs")
		if not ok then
			return
		end

		-- compatibility shim for older plugins using deprecated ft_to_lang
		local parsers = require("nvim-treesitter.parsers")
		if not parsers.ft_to_lang then
			parsers.ft_to_lang = function(ft)
				return vim.treesitter.language.get_lang(ft) or ft
			end
		end

		treesitter.setup({
			highlight = {
				enable = true,
				disable = { "latex" },
			},
			indent = { enable = true },
			autotag = {
				enable = true,
			},
			ensure_installed = {
				"json",
				"javascript",
				"typescript",
				"yaml",
				"html",
				"css",
				"markdown",
				"markdown_inline",
				"bash",
				"python",
				"latex",
				"lua",
				"vim",
				"gitignore",
				"vimdoc",
				"c",
				"bibtex",
			},
			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<C-space>",
					node_incremental = "<C-space>",
					scope_incremental = false,
					node_decremental = "<bs>",
				},
			},
		})
	end,
}
