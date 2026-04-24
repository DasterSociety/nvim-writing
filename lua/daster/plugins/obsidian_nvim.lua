return {
	"epwalsh/obsidian.nvim",
	version = "*", -- recommended, use latest release instead of latest commit
	lazy = true,
	ft = "markdown",
	-- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
	-- event = {
	--   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
	--   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
	--   -- refer to `:h file-pattern` for more examples
	--   "BufReadPre path/to/my-vault/*.md",
	--   "BufNewFile path/to/my-vault/*.md",
	-- },
	dependencies = {
		-- Required.
		"nvim-lua/plenary.nvim",

		-- see below for full list of optional dependencies 👇
	},
	opts = {
		ui = { enable = false },
		workspaces = {
			{
				name = "auto",
				path = function()
					return assert(vim.fs.root(0, { ".obsidian" }))
				end,
				overrides = {
					notes_subdir = vim.NIL,
					new_notes_location = "current_dir",
					disable_frontmatter = true,
				},
			},
			{
				name = "PhD",
				path = "~/path/to/your/obsidian/vault", -- change to your vault path
			},
		},

		-- see below for full list of options 👇
	},
}
