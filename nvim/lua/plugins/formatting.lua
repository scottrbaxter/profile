-- Formatters migrated from lvim.lsp.null-ls.formatters (LunarVim config)
-- null-ls is deprecated; LazyVim uses conform.nvim as its formatting engine.

return {
  {
    "stevearc/conform.nvim",
    opts = {
      -- was: formatters.setup { black, isort (python), prettier (ts), shfmt }
      formatters_by_ft = {
        python = { "isort", "black" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        -- sh = { "shfmt" } is already a LazyVim default
      },
      formatters = {
        prettier = {
          -- was: extra_args = { "--print-with", "100" } — note: "--print-with" is
          -- not a real prettier flag; the correct one is --print-width
          append_args = { "--print-width=100" },
        },
      },
    },
  },
}
