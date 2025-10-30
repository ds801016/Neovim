return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        always_show_bufferline = true, -- keep visible even with one buffer
      },
    },
    keys = function()
      local map = vim.keymap.set
      local del = vim.keymap.del

      -- Remove only unwanted LazyVim buffer mappings
      local remove_keys = {
        "<leader>bb", -- Switch to Other Buffer
        "<leader>bD", -- Delete Buffer and Window
        "<leader>be", -- Buffer Explorer
        "<leader>bl", -- Delete Buffers to the Left
        "<leader>bo", -- Delete Other Buffers
        "<leader>br", -- Delete Buffers to the Right
        "<leader>bn", -- New buffer (we will reuse this for Non-Pinned)
      }
      for _, key in ipairs(remove_keys) do
        pcall(del, "n", key)
      end

      -- Keep wanted defaults and add new clean mappings

      -- Next / Previous buffer
      map("n", "bl", ":bnext<CR>", { desc = "Next buffer" })
      map("n", "bh", ":bprevious<CR>", { desc = "Previous buffer" })

      -- Delete current buffer
      map("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

      -- Delete non-pinned buffers (reuse N)
      map("n", "<leader>bN", "<cmd>BufferLineCloseNonPinned<CR>", { desc = "Delete non-pinned buffers" })

      -- Toggle pin
      map("n", "<leader>bp", "<cmd>BufferLineTogglePin<CR>", { desc = "Toggle buffer pin" })

      -- Jump directly to buffer 1–9
      for i = 1, 9 do
        map("n", ("<leader>%d"):format(i), function()
          require("bufferline").go_to_buffer(i, true)
        end, { desc = ("Go to buffer %d"):format(i) })
      end
    end,
  },
}
