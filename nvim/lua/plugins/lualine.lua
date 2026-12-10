-- lualine theme migrated from lvim.builtin.lualine.options.theme (LunarVim config)

local colors = {
  black = "#0f1419", -- black
  light_black = "#14191f", -- lighter black
  slight_black = "#303c4b", -- slightly lighter black
  dark_grey = "#3e4b59", -- dark grey
  dark_yellow = "#b8cc52", -- dark yellow
  faint_yellow = "#e6e1cf", -- faint yellow
  yellow = "#ffee99", -- yellow
  light_blue = "#36a3d9", -- light blue
  light_red = "#f07178", -- light red
  d_black = "#000000", -- distinguished text black
  d_grey = "#8a8a8a", -- distinguished normal grey
  d_orange = "#c86627", -- distinguished normal orange
  d_yellow = "#afaf69", -- distinguished insert yellow
  d_red = "#a46361", -- distinguished visual red
  d_blue = "#6886ab", -- distinguished replace blue
}

return {
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = {
          normal = {
            c = { fg = colors.d_grey, bg = colors.light_black },
            a = { fg = colors.d_black, bg = colors.d_grey, gui = "bold" },
            b = { fg = colors.faint_yellow, bg = colors.light_black },
          },
          insert = {
            a = { fg = colors.black, bg = colors.d_yellow, gui = "bold" },
            b = { fg = colors.faint_yellow, bg = colors.light_black },
          },
          visual = {
            a = { fg = colors.black, bg = colors.d_red, gui = "bold" },
            b = { fg = colors.faint_yellow, bg = colors.light_black },
          },
          replace = {
            a = { fg = colors.black, bg = colors.d_blue, gui = "bold" },
            b = { fg = colors.faint_yellow, bg = colors.light_black },
          },
          inactive = {
            c = { fg = colors.faint_yellow, bg = colors.black },
            a = { fg = colors.faint_yellow, bg = colors.light_black, gui = "bold" },
            b = { fg = colors.faint_yellow, bg = colors.light_black },
          },
        },
      },
      sections = {
        lualine_c = {
          { "filename", path = 1 },
        },
        lualine_y = {
          { "progress", separator = " ", padding = { left = 1, right = 0 } },
          { "filetype", padding = { left = 1, right = 1 } },
        },
        lualine_z = {
          { "location", padding = { left = 0, right = 1 } },
        },
      },
    },
  },
}
