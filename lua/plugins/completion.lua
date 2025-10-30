return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local lsp = vim.lsp
      local pickers = require("telescope.pickers")
      local finders = require("telescope.finders")
      local conf = require("telescope.config").values
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")

      vim.keymap.set("n", "gA", function()
        -- clear pending typeahead so 'A' doesn't leak
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Ignore>", true, false, true), "n", false)

        local params = lsp.util.make_position_params()
        lsp.buf_request(0, "textDocument/completion", params, function(_, result)
          if not result then
            return
          end
          local items = result.items or result
          if not items or #items == 0 then
            return
          end

          local filtered = {}
          for _, item in ipairs(items) do
            if item.kind == 5 or item.kind == 6 or item.kind == 9 then
              table.insert(filtered, item)
            end
          end
          if #filtered == 0 then
            filtered = items
          end

          pickers
            .new({}, {
              prompt_title = "LSP Object Keys",
              finder = finders.new_table({
                results = filtered,
                entry_maker = function(it)
                  return { value = it, display = it.label, ordinal = it.label }
                end,
              }),
              sorter = conf.generic_sorter({}),
              attach_mappings = function(bufnr)
                actions.select_default:replace(function()
                  actions.close(bufnr)
                  local entry = action_state.get_selected_entry()
                  if entry then
                    -- remove trailing ? or : only when inserting
                    local clean = entry.value.label:gsub("[%?:]+$", "")
                    vim.api.nvim_put({ clean }, "c", true, true)
                  end
                end)
                return true
              end,
            })
            :find()
        end)
      end, { desc = "Insert LSP object key", noremap = true, silent = true })
    end,
  },
}
