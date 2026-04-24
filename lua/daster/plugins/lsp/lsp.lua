return {
	"hrsh7th/cmp-nvim-lsp",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/lazydev.nvim", opts = {} },
		{ "barreiroleo/ltex_extra.nvim" },
	},
	config = function()
		-- import cmp-nvim-lsp plugin
		local cmp_nvim_lsp = require("cmp_nvim_lsp")

		-- used to enable autocompletion (assign to every lsp server config)
		local capabilities = cmp_nvim_lsp.default_capabilities()

		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		vim.lsp.config("ltex", {
			filetypes = { "tex", "markdown" },
			settings = {
				ltex = {
					language = "en-US",
				},
			},
			on_attach = function()
				require("ltex_extra").setup({
					load_langs = { "en-US" },
					init_check = true,
					path = vim.fn.stdpath("data") .. "/ltex",
				})
			end,
		})

end,
}
