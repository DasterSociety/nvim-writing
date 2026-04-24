return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				tex = { "latexindent" },
				markdown = { "prettier" },
				bib = {
					command = "bibtex-tidy",
					args = { "--quiet" },
					stdin = true,
				},
			},
			format_on_save = {
				filetype = { "bib" },
			},
		})

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_fallback = true,
				async = true,
				timeout_ms = 1000,
			})
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
