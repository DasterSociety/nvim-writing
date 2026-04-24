-- Function to switch between colorschemes
local colorschemes = {
	tokyonight = "tokyonight",
	kanagawa = "kanagawa-dragon",
	catppuccin = "catppuccin",
}
-- Define a global function to switch color schemes
function LoadColorScheme(name)
	if colorschemes[name] then
		vim.cmd("colorscheme " .. colorschemes[name])
		print("Loaded colorscheme: " .. name)
	else
		print("Error: Colorscheme '" .. name .. "' not found!")
	end
end
-- Set the default colorscheme after Lazy.nvim is fully loaded
vim.api.nvim_create_autocmd("User", {
	pattern = "LazyVimStarted", -- Trigger after Lazy.nvim finishes loading plugins
	callback = function()
		LoadColorScheme("catppuccin") -- Change to your desired default
	end,
})
