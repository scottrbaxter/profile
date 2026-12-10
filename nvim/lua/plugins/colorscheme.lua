-- Custom colorscheme: space-vim-custom (vimscript, copied from ~/.config/lvim/colors/)
-- The theme file lives in nvim/colors/space-vim-custom.vim (on the runtimepath).
--
-- Mechanism: lazy.nvim calls require("lazyvim").setup(opts) for the LazyVim plugin
-- (loader.lua M.config -> require(main).setup(opts)), which routes opts.colorscheme
-- into LazyVim's config and applies it at startup. A single valid spec is all that's
-- needed; a bare { event=..., init=... } table with no plugin identifier is rejected
-- by lazy.nvim as an "Invalid plugin spec".

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "space-vim-custom",
    },
  },
}