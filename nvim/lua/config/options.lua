-- Options migrated from LunarVim config (~/.config/lvim/config.lua)
-- Each section notes the original lvim setting it replaces.

-- Colorscheme background: space-vim-custom uses g:space_vim_dark_background (default 235)
-- Lower values = darker background. 234 = #212026 (darkest available)
vim.g.space_vim_dark_background = 234

-- Enable dark background for proper color rendering
vim.o.background = "dark"

-- Enable 24-bit true color support for better color rendering
vim.o.termguicolors = true

-- Transparency settings (LazyVim uses pumblend for popup transparency)
-- Set to 0 for no transparency, or adjust for desired blend effect
-- LunarVim had lvim.transparent_window = true, which maps to winblend/pumblend
-- Values: 0 = opaque, 100 = fully transparent, 10-30 = subtle transparency
-- vim.opt.pumblend = 20  -- Popup blend (subtle transparency)
-- vim.opt.winblend = 20  -- Window blend (subtle transparency for floating windows)

-- was: vim.cmd "set iskeyword+=-"
vim.opt.iskeyword:append("-")

-- was: vim.cmd "set whichwrap=b,s" (do not wrap cursor)
vim.opt.whichwrap = "b,s"

-- was: set nowrap / set tabstop=2 / set shiftwidth=2 / set expandtab / set list
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.backspace = "indent,eol,start"

-- Line numbers: show absolute line numbers (not relative)
vim.opt.number = true
vim.opt.relativenumber = false

-- Narrow the sidebar: control sign column and fold column width
-- signcolumn: "no" = hidden, "auto" = auto-width, "yes" = fixed width, "number" = combined with line numbers
vim.opt.signcolumn = "auto"
-- foldcolumn: number of columns for folding (0 = hidden)
-- Note: foldcolumn behavior varies by Neovim version; 0 should hide it
vim.opt.foldcolumn = "0"

-- was: set list lcs=eol:¬,tab:▸\- (final effective value in the old config;
-- the intermediate trail/extends/precedes settings were overwritten by the last `set`)
vim.opt.listchars = { eol = "¬", tab = "▸-" }

-- was: vim.opt.timeoutlen = 10
-- NOTE: 10ms is too short for human typing; <space>w and other <leader> mappings
-- fail because vim processes <space> as cursor-right before the next key arrives.
-- 500ms is comfortable for most users while still feeling responsive.
vim.opt.timeoutlen = 500

-- was: vim.opt.foldmethod = "indent" / vim.opt.foldenable = false
vim.opt.foldmethod = "indent"
vim.opt.foldenable = false

-- was: vim.diagnostic.config({ virtual_text = false })
-- line diagnostics will not auto display; use <space>t (Trouble) or gl
vim.diagnostic.config({ virtual_text = false })

-- was: lvim.format_on_save = false
vim.g.autoformat = false

-- was: lvim.transparent_window = true
-- LazyVim equivalent: floating window transparency is handled per-plugin
-- (neo-tree/noice). Nothing global to set; see editor.lua if unwanted borders appear.

-- was: lvim.colorscheme = "space-vim-custom"
-- handled in lua/plugins/colorscheme.lua

-- was: lvim.builtin.illuminate.active = false
-- LazyVim does not ship illuminate, so nothing to disable.

-- was: let g:gitblame_enabled = 0
-- git-blame.nvim dropped; LazyVim ships gitsigns (blame via :Gitsigns blame_line)

-- was: lvim.builtin.lualine.style = "default"
-- LazyVim configures lualine sections itself; see lua/plugins/lualine.lua for the theme.
