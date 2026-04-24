-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')
-- colorschemes
-- TOKYONIGHT
keymap.set("n", "<leader>at", function()
	LoadColorScheme("tokyonight")
end, { desc = "Tokyonight Colorscheme" })
-- KANAGAWA
keymap.set("n", "<leader>ak", function()
	LoadColorScheme("kanagawa")
end, { desc = "Kanagawa Colorscheme" })
-- CATPPUCCIN
keymap.set("n", "<leader>ac", function()
	LoadColorScheme("catppuccin")
end, { desc = "Catppuccin Colorscheme" })
-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

-- My keymaps
keymap.set("n", "k", "gk", { noremap = true, silent = true })
keymap.set("n", "j", "gj", { noremap = true, silent = true })

-- SPELL checker
keymap.set("n", "<leader>sc", ":set spell!<CR>", { desc = "Toggle spell checker" })

-- Thesaurus
local function thesaurus_lookup()
	local word = vim.fn.expand("<cword>")
	local url = "https://api.datamuse.com/words?ml=" .. word .. "&max=30"
	vim.system({ "curl", "-s", url }, { text = true }, function(result)
		if result.code ~= 0 or result.stdout == "" then
			vim.schedule(function()
				vim.notify("Thesaurus: request failed", vim.log.levels.ERROR)
			end)
			return
		end
		local ok, data = pcall(vim.json.decode, result.stdout)
		if not ok or not data or #data == 0 then
			vim.schedule(function()
				vim.notify("No synonyms found for: " .. word, vim.log.levels.INFO)
			end)
			return
		end
		local synonyms = {}
		for _, item in ipairs(data) do
			table.insert(synonyms, item.word)
		end
		vim.schedule(function()
			local pickers = require("telescope.pickers")
			local finders = require("telescope.finders")
			local conf = require("telescope.config").values
			local actions = require("telescope.actions")
			local action_state = require("telescope.actions.state")
			pickers.new({}, {
				prompt_title = "Synonyms for: " .. word,
				finder = finders.new_table({ results = synonyms }),
				sorter = conf.generic_sorter({}),
				attach_mappings = function(prompt_bufnr)
					actions.select_default:replace(function()
						local selection = action_state.get_selected_entry()
						actions.close(prompt_bufnr)
						vim.cmd("normal! ciw" .. selection[1])
					end)
					return true
				end,
			}):find()
		end)
	end)
end
keymap.set("n", "<leader>th", thesaurus_lookup, { desc = "Thesaurus lookup" })

-- Zen mode
keymap.set("n", "<leader>zz", "<cmd>ZenMode<CR>", { desc = "Toggle Zen Mode" })
keymap.set("n", "<leader>zt", "<cmd>Twilight<CR>", { desc = "Toggle Twilight" })
keymap.set("n", "<leader>zp", "<cmd>PencilToggle<CR>", { desc = "Toggle Pencil hard/soft wrap" })
