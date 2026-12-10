-- Additional plugins from lvim.plugins (LunarVim config), ported 1:1
-- Dropped (replaced by LazyVim builtins/extras):
--   folke/trouble.nvim      -> LazyVim core
--   mfussenegger/nvim-dap-python -> extras.lang.python
--   nvim-neotest/neotest    -> extras.test.core
--   neotest-python           -> extras.lang.python
--   tpope/vim-surround       -> extras.coding.mini-surround
--   f-person/git-blame.nvim  -> LazyVim ships gitsigns (was disabled anyway)
--   rktjmp/lush.nvim         -> only needed for Lua-authored themes
-- Replaced:
--   norcalli/nvim-colorizer.lua (archived) -> catgoose/nvim-colorizer.lua (maintained fork)

return {
  { "catgoose/nvim-colorizer.lua", opts = {} },
  { "sindrets/diffview.nvim", dependencies = "nvim-lua/plenary.nvim" },
  "ojroques/vim-oscyank",
  "karb94/neoscroll.nvim",
  "farmergreg/vim-lastplace",
  "ntpeters/vim-better-whitespace",
}
