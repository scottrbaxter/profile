-- Linters migrated from lvim.lsp.null-ls.linters (LunarVim config)
-- null-ls is deprecated; LazyVim uses nvim-lint for standalone linters.
-- Note: the python extra also enables the ruff LSP (real-time diagnostics);
-- the nvim-lint ruff linter below preserves the old lint-on-save behavior.

return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      -- was: linters.setup { ruff (python, --config _ruff.toml), shellcheck (--severity warning) }
      linters_by_ft = {
        python = { "ruff" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
        zsh = { "shellcheck" },
      },
      linters = {
        ruff = {
          -- was: extra_args = { "--config", "~/development/profile/_ruff.toml" }
          -- verify at runtime that `ruff --config <path> check ...` is accepted
          prepend_args = { "--config", vim.fn.expand("~/development/profile/_ruff.toml") },
        },
        shellcheck = {
          -- was: extra_args = { "--severity", "warning" }
          prepend_args = { "--severity", "warning" },
        },
      },
    },
  },
}
