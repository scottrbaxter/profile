-- Treesitter: parsers + indent behavior migrated from lvim.builtin.treesitter.*

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      -- was: lvim.builtin.treesitter.ensure_installed
      -- (LazyVim already ships most of these; dockerfile is the addition)
      ensure_installed = {
        "bash",
        "dockerfile",
        "javascript",
        "json",
        "lua",
        "python",
        "typescript",
        "yaml",
      },
      -- was: lvim.builtin.treesitter.indent = { enable = true, disable = {...} }
      indent = { enable = true, disable = { "json", "lua", "python", "yaml" } },
      -- was: vim.opt.foldmethod = "indent" (options.lua) — keep vim indent folding,
      -- not treesitter expr folding
      folds = { enable = false },
    },
  },
}
