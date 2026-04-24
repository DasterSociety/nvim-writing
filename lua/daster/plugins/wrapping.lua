return {
  "reedes/vim-pencil",
  ft = { "tex", "latex", "markdown", "typst" },
  config = function()
    vim.g["pencil#wrapModeDefault"] = "soft"
    vim.g["pencil#autoformat"] = 0       -- no auto-reflow while typing
    vim.g["pencil#textwidth"] = 80       -- used only if hard mode is toggled on

    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "tex", "latex", "markdown", "typst" },
      callback = function()
        vim.fn["pencil#init"]({ wrap = "soft" })
      end,
    })
  end,
}
