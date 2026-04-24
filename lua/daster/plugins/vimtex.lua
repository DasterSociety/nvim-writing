return {
	"lervag/vimtex",
	lazy = false, -- lazy-loading will disable inverse search
	config = function()
		vim.api.nvim_create_autocmd({ "FileType" }, {
			group = vim.api.nvim_create_augroup("lazyvim_vimtex_conceal", { clear = true }),
			pattern = { "bib", "tex" },
			callback = function()
				vim.wo.conceallevel = 0
			end,
		})

		vim.g.vimtex_compiler_method = "latexmk"
		vim.g.vimtex_mappings_disable = { ["n"] = { "K" } } -- disable `K` as it conflicts with LSP hover
		vim.g.vimtex_quickfix_method = vim.fn.executable("pplatex") == 1 and "pplatex" or "latexlog"
		vim.g.vimtex_view_method = "sioyek"
		vim.g.vimtex_view_sioyek_exe = "/Applications/sioyek.app/Contents/MacOS/sioyek"
		vim.g.vimtex_log_ignore = {
			"Underfull",
			"Overfull",
			"specifier changed to",
			"Token not allowed in a PDF string",
		}
		vim.g.vimtex_quickfix_ignore_filters = {
			"Underfull",
			"Overfull",
		}
		vim.g.vimtex_compiler_latexmk = {
			build_dir = "build", -- Store auxiliary files in a 'build' folder
			continuous = true, -- Enable continuous mode
			options = {
				"-pdf", -- Output to PDF
				"-bibtex",
				"-shell-escape", -- Enable shell-escape if you need it
				"-interaction=nonstopmode", -- Continue without stopping at errors
				"-synctex=1", -- Enable SyncTeX for syncing
				"-quiet",
			},
		}
	end,
}
