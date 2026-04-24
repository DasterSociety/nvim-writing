return {
	"petertriho/nvim-scrollbar",
	event = "BufReadPost",
	config = function()
		require("scrollbar").setup({
			handle = {
				highlight = "Visual",
			},
			marks = {
				Search = { highlight = "Search" },
				Error = { highlight = "DiagnosticError" },
				Warn = { highlight = "DiagnosticWarn" },
				Info = { highlight = "DiagnosticInfo" },
				Hint = { highlight = "DiagnosticHint" },
			},
			excluded_filetypes = {
				"NvimTree",
				"alpha",
				"lazy",
				"mason",
				"TelescopePrompt",
			},
		})

		local scrollbar = require("scrollbar")
		vim.api.nvim_create_autocmd({ "BufEnter", "WinScrolled", "VimResized", "QuitPre" }, {
			callback = function()
				scrollbar.render()
			end,
		})
	end,
}
