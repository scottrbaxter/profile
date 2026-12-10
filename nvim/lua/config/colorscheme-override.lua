-- Force darker background after colorscheme loads
-- The space-vim-custom colorscheme has s:colors table overriding 256-color codes
-- This ensures the editor background is as dark as desired

-- Use a deferred approach to ensure this runs after the colorscheme is fully applied
vim.defer_fn(function()
  -- Override Normal background to be dark grey (not black)
  -- #1c1c1c is 256-color code 234 (dark grey)
  vim.api.nvim_set_hl(0, "Normal", { bg = "#1c1c1c" })
end, 100)
