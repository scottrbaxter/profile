-- Enable transparency by overriding background colors to NONE
-- This allows terminal transparency to show through the main editor background
-- But keeps sidebar and status bar with solid backgrounds for better visual separation

-- Use a deferred approach to ensure this runs after the colorscheme is fully applied
vim.defer_fn(function()
  -- Set main editor background to NONE to allow terminal transparency
  vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
  
  -- Keep sidebar and status bar with solid backgrounds for visual separation
  -- These will use the colorscheme's background colors, not NONE
  -- (We don't override them here, so they keep their original colors from the colorscheme)
  
  -- Set other UI elements that should remain visible
  -- Note: Visual is NOT overridden here, so it keeps its colorscheme background
  vim.api.nvim_set_hl(0, "Search", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "IncSearch", { bg = "NONE" })
  vim.api.nvim_set_hl(0, "MatchParen", { bg = "NONE" })
end, 200)
