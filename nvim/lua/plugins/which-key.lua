-- which-key customizations for user's keybinding preferences
return {
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      -- Move the windows group from <leader>w to <leader>W
      -- This ensures <space>w is reserved for save (mapped in keymaps.lua)
      -- and <space>W opens the windows submenu
      for _, mode_spec in ipairs(opts.spec) do
        for _, entry in ipairs(mode_spec) do
          if type(entry) == "table" and entry[1] == "<leader>w" and entry.group == "windows" then
            entry[1] = "<leader>W"
          end
        end
      end
      -- Add <leader>w as a direct action (save) in the which-key menu
      -- This shows it in the popup but doesn't create a submenu
      table.insert(opts.spec, {
        mode = { "n", "x" },
        { "<leader>w", desc = "Save file" },
      })
    end,
  },
}
