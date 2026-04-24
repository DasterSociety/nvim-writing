return {
	"folke/zen-mode.nvim",
	cmd = "ZenMode",
	keys = {
		{ "<leader>zz", "<cmd>ZenMode<CR>", desc = "Toggle Zen Mode" },
	},
	opts = {
		window = {
			backdrop = 0.90,
			width = 90,
			height = 1,
			options = {
				signcolumn = "no",
				number = false,
				relativenumber = false,
				cursorline = true,
				foldcolumn = "0",
				list = false,
			},
		},
		plugins = {
			options = {
				enabled = true,
				ruler = false,
				showcmd = false,
				laststatus = 0,
			},
			twilight = { enabled = true },
			gitsigns = { enabled = false },
			tmux = { enabled = false },
			alacritty = { enabled = false },
		},
		on_open = function(_win)
			vim.cmd("NvimTreeClose")
			vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE", underline = true, sp = "#414868" })
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				group = vim.api.nvim_create_augroup("ZenCenter", { clear = true }),
				callback = function() vim.cmd("normal! zz") end,
			})
		end,
		on_close = function()
			vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE" })
			vim.api.nvim_del_augroup_by_name("ZenCenter")
		end,
	},
}
