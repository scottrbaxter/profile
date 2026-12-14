-- bootstrap lazy.nvim, LazyVim and your plugins
-- migrated from LunarVim (~/.config/lvim/config.lua) — see profile/nvim/README notes

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- LazyVim core (must be imported first)
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    -- LazyVim extras (replacements for LunarVim builtins)
    { import = "lazyvim.plugins.extras.coding.mini-comment" }, -- was: comment.nvim (<space>r preserved in keymaps.lua)
    { import = "lazyvim.plugins.extras.coding.mini-surround" }, -- was: tpope/vim-surround
    { import = "lazyvim.plugins.extras.lang.python" }, -- pyright + ruff LSP, neotest-python, dap-python, venv-selector
    { import = "lazyvim.plugins.extras.test.core" }, -- was: neotest + neotest-python
    { import = "lazyvim.plugins.extras.dap.core" }, -- was: nvim-dap-python (needs nvim-dap)
    -- your custom plugins (lua/plugins/*.lua)
    { import = "plugins" },
  },
  defaults = {
    -- custom plugins load at startup (same as LunarVim's lvim.plugins)
    lazy = false,
    version = false,
  },
  install = { colorscheme = { "space-vim-custom", "habamax" } },
  checker = { enabled = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
