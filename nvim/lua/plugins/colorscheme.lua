-- Custom colorscheme: space-vim-custom (vimscript, copied from ~/.config/lvim/colors/)
-- The theme file lives in nvim/colors/space-vim-custom.vim (on the runtimepath).

return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "space-vim-custom",
    },
  },
  {
    -- belt-and-braces: re-apply after LazyVim's own VeryLazy handling, in case
    -- its default (tokyonight) is applied later in the startup order
    event = "VeryLazy",
    priority = 100,
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          vim.cmd.colorscheme("space-vim-custom")
        end,
      })
    end,
  },
}
