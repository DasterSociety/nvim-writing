return {
  "kylechui/nvim-surround",
  event = { "BufReadPre", "BufNewFile" },
  version = "*",
  config = function()
    -- import nvim-surround
    local surround = require("nvim-surround")

    -- configure nvim-surround
    surround.setup({})

    -- predefined LaTeX surrounds (add more here)
    local latex_surrounds = {
      { key = "r", cmd = "rev", desc = "\\rev{}" },
      { key = "b", cmd = "textbf", desc = "\\textbf{}" },
      { key = "i", cmd = "textit", desc = "\\textit{}" },
      { key = "e", cmd = "emph", desc = "\\emph{}" },
      { key = "u", cmd = "underline", desc = "\\underline{}" },
    }

    -- surround selection with LaTeX command
    local function surround_selection(before, after)
      vim.cmd('normal! gv"zd') -- reselect and delete into register z
      local text = vim.fn.getreg("z")
      local trailing_newline = text:sub(-1) == "\n"
      if trailing_newline then
        text = text:sub(1, -2)
      end
      local result = before .. text .. after
      if trailing_newline then
        result = result .. "\n"
      end
      vim.fn.setreg("z", result)
      vim.cmd('normal! "zP')
    end

    -- show menu and apply surround
    local function latex_surround_menu()
      local lines = { "Surround with:" }
      for _, item in ipairs(latex_surrounds) do
        table.insert(lines, string.format("  [%s] %s", item.key, item.desc))
      end
      table.insert(lines, "  [c] Custom command...")
      table.insert(lines, "  [E] Environment...")
      table.insert(lines, "")
      table.insert(lines, "Press key: ")

      vim.api.nvim_echo({ { table.concat(lines, "\n"), "Normal" } }, false, {})

      local char = vim.fn.getcharstr()
      vim.cmd("redraw")

      -- check predefined commands
      for _, item in ipairs(latex_surrounds) do
        if char == item.key then
          surround_selection("\\" .. item.cmd .. "{", "}")
          return
        end
      end

      -- custom command
      if char == "c" then
        local cmd = vim.fn.input("LaTeX command: ")
        if cmd ~= "" then
          surround_selection("\\" .. cmd .. "{", "}")
        end
        return
      end

      -- environment
      if char == "E" then
        local env = vim.fn.input("Environment: ")
        if env ~= "" then
          surround_selection("\\begin{" .. env .. "}\n", "\n\\end{" .. env .. "}")
        end
        return
      end

      vim.api.nvim_echo({ { "Cancelled", "WarningMsg" } }, false, {})
    end

    -- set keymaps
    local keymap = vim.keymap -- for conciseness

    keymap.set("v", "<leader>ss", function()
      latex_surround_menu()
    end, { desc = "LaTeX surround menu" })
  end,
}
