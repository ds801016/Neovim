return {
  {
    "neovim/nvim-lspconfig",
    keys = {
      {
        "gd",
        function()
          vim.lsp.buf.definition() -- direct LSP jump, no fzf
        end,
        desc = "Go to Definition (Direct)",
      },
    },
  },
}
