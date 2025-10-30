return {
  {
    "folke/trouble.nvim",
    opts = {
      focus = true, -- new Trouble option: ensure window gets focus
    },
    keys = {
      {
        "<leader>xx",
        function()
          require("trouble").toggle("diagnostics")
          vim.cmd("wincmd l") -- move focus to Trouble window
        end,
        desc = "Toggle Trouble diagnostics and focus",
      },
    },
  },
}
