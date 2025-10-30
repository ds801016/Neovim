return {
  {
    "ibhagwan/fzf-lua",
    opts = function(_, opts)
      opts.lsp = opts.lsp or {}
      opts.lsp.enable = false -- completely disable LSP hooks
      return opts
    end,
  },
  {
    "neovim/nvim-lspconfig",
    keys = {
      {
        "gd",
        function()
          vim.lsp.buf.definition() -- jump directly
        end,
        desc = "Go to Definition (LSP direct)",
      },
    },
  },
}
