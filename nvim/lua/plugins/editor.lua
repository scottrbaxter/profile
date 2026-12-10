-- Editor UI tweaks migrated from the LunarVim config

return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        -- was: lvim.builtin.bufferline.options.indicator = { style = "icon", icon = "▎" }
        indicator = { style = "icon", icon = "▎" },
      },
    },
  },
  {
    "folke/which-key.nvim",
    opts = {
      -- was: lvim.builtin.which_key.setup.plugins.presets.z = true (folding keymaps)
      plugins = { presets = { z = true } },
    },
  },
  -- was: lvim.builtin.nvimtree.setup.view.side = "left"
  -- LazyVim uses neo-tree, whose default position is already "left" — nothing to do.
  -- was: lvim.builtin.illuminate.active = false
  -- LazyVim does not ship illuminate — nothing to disable.
}
