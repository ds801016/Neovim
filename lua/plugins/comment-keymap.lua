return {
  {
    "numToStr/Comment.nvim",
    keys = function()
      local map = vim.keymap.set
      local api = require("Comment.api")

      -- Toggle comment on the current line (Cmd+/ or Ctrl+/)
      map("n", "<D-/>", api.toggle.linewise.current, { desc = "Toggle comment line" }) -- macOS Command + /
      map("n", "<C-/>", api.toggle.linewise.current, { desc = "Toggle comment line" }) -- Linux/Windows Ctrl + /

      -- Toggle comment on selection
      map("v", "<D-/>", function()
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<ESC>", true, false, true), "nx", false)
        api.toggle.linewise(vim.fn.visualmode())
      end, { desc = "Toggle comment selection" })

      map("v", "<C-/>", function()
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<ESC>", true, false, true), "nx", false)
        api.toggle.linewise(vim.fn.visualmode())
      end, { desc = "Toggle comment selection" })
    end,
  },
}
