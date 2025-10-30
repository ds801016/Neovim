return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        always_show_bufferline = true,
      },
    },
    config = function(_, opts)
      require("bufferline").setup(opts)

      local map = vim.keymap.set
      local del = vim.keymap.del

      -- Remove any conflicting defaults
      for _, key in ipairs({
        "<leader>bl",
        "<leader>bh",
        "bl",
        "bh",
        "bx",
        "<C-x>",
      }) do
        pcall(del, "n", key)
      end

      -- Buffer navigation
      map("n", "bl", ":bnext<CR>", { desc = "Next buffer", noremap = true, silent = true })
      map("n", "bh", ":bprevious<CR>", { desc = "Previous buffer", noremap = true, silent = true })

      -- Delete current buffer
      map("n", "bx", ":bdelete<CR>", { desc = "Delete buffer", noremap = true, silent = true })

      -- Close split/window
      map("n", "<C-x>", "<C-w>c", { desc = "Close current split", noremap = true, silent = true })

      -- Delete non-pinned buffers
      map("n", "<leader>bN", "<cmd>BufferLineCloseNonPinned<CR>", { desc = "Delete non-pinned buffers" })

      -- Toggle pin
      map("n", "<leader>bp", "<cmd>BufferLineTogglePin<CR>", { desc = "Toggle buffer pin" })

      -- Jump to buffer 1–9
      for i = 1, 9 do
        map("n", ("<leader>%d"):format(i), function()
          require("bufferline").go_to_buffer(i, true)
        end, { desc = ("Go to buffer %d"):format(i) })
      end
    end,
  },
}
