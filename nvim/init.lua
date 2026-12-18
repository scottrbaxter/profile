-- bootstrap lazy.nvim, LazyVim and your plugins
-- Ensure profile lua modules are in the runtime path
vim.opt.runtimepath:append(vim.fn.stdpath("config"))

require("config.lazy")
require("config.transparency")
