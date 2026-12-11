-- Linters migrated from lvim.lsp.null-ls.linters (LunarVim config)
-- null-ls is deprecated; LazyVim uses nvim-lint for standalone linters.
-- Note: the python extra also enables the ruff LSP (real-time diagnostics);
-- the nvim-lint ruff linter below preserves the old lint-on-save behavior.

-- profile repo root: $PROFILE_PATH is exported in omz/_zshrc; fall back to the
-- default checkout location when nvim is launched outside an interactive shell
local profile_root = os.getenv("PROFILE_PATH") or vim.fn.expand("~/development/profile")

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
          -- resolve the repo root from $PROFILE_PATH so the config path follows
          -- the checkout location
          prepend_args = { "--config", profile_root .. "/_ruff.toml" },
        },
        shellcheck = {
          -- was: extra_args = { "--severity", "warning" }
          prepend_args = { "--severity", "warning" },
        },
      },
    },
  },
}
