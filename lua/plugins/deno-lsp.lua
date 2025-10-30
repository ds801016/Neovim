return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local util = require("lspconfig.util")
      opts.servers = opts.servers or {}

      opts.servers.denols = {
        root_dir = util.root_pattern("deno.json", "deno.jsonc", "tsconfig.json", ".git"),
        settings = {
          deno = {
            enable = true,
            lint = true,
            unstable = true,
            suggest = {
              imports = {
                hosts = {
                  ["https://deno.land"] = true,
                  ["https://cdn.skypack.dev"] = true,
                  ["https://esm.sh"] = true,
                  ["https://jsr.io"] = true,
                },
              },
            },
            -- relax import checking
            inlayHints = {
              parameterNames = { enabled = "all" },
              parameterTypes = { enabled = true },
              variableTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
            },
            codeLens = { implementations = true, references = true },
          },
        },
      }
    end,
  },
}
