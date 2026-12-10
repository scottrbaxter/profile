# Neovim config (LazyVim migration)

Migrated from the deprecated LunarVim config (`profile/vim/config.lua`) on 2026-12-10.

## Layout

- `init.lua` — bootstrap; loads `lua/config/lazy.lua`
- `lua/config/lazy.lua` — lazy.nvim bootstrap + LazyVim extras
- `lua/config/options.lua` — editor options (ported 1:1 from LunarVim config)
- `lua/config/keymaps.lua` — all mappings (ported 1:1; quirks preserved, flagged inline)
- `lua/config/autocmds.lua` — autocommands (formatoptions, j2 filetype, OSC52 yank, gitcommit)
- `lua/plugins/` — plugin specs: colorscheme, lualine theme, treesitter, editor UI,
  formatting (conform), linting (nvim-lint), misc (oscyank, neoscroll, lastplace,
  diffview, colorizer, better-whitespace)
- `colors/space-vim-custom.vim` — custom vimscript colorscheme (unchanged)

## Extras imported

`coding.mini-comment`, `coding.mini-surround`, `lang.python`, `test.core`, `dap.core`

## Rollback

Old LunarVim config is untouched at `~/.config/lvim`. To roll back:

```sh
rm ~/.config/nvim && mkdir ~/.config/nvim
```

## External tool dependencies

- python: `black`, `isort`, `ruff` (installed via pip/pyenv)
- typescript: `prettier` (npm)
- shell: `shellcheck` (brew), `shfmt` (brew)
- treesitter parsers compile with the `tree-sitter` CLI (brew)

## Linting

- Lua: `lua_ls` (configured via `.luarc.json` to recognize plugin globals: vim, MiniComment, MiniSurround, Snacks)
- Python: `ruff` (configured via `_ruff.toml`)
- Shell: `shellcheck` (severity=warning)
- Run linters manually: `:Lint` (nvim-lint) or `:lua require('lint').try_lint()`

## Known quirks preserved from the old config

- `nmap q :q` shadows macro recording in normal mode
- `nmap t :Trouble document_diagnostics` shadows till-char motions
- `nmap gg gg^`, `nmap v ve` (intentional per old config)
- `tfvars` filetype maps to `conf`
- prettier `--print-width=100` (old config had invalid `--print-with`)

## Keybinding notes

- `<space>w` → save (appears in which-key menu as "Save file"; always works regardless of delay)
- `<space>W` → windows submenu (which-key group, moved from `<leader>w` to avoid conflict)
- `timeoutlen=500` (was 10 in old config; improves responsiveness for all `<leader>` mappings)

## Colorscheme background

- The `space-vim-custom` colorscheme has a `s:colors` table that overrides certain 256-color codes
- `lua/config/colorscheme-override.lua` forces the editor background to `#1c1c1c` (dark grey) via deferred highlight override
- Sidebar colors (LineNr, SignColumn) remain unchanged from the original colorscheme
- Adjust the hex color in `colorscheme-override.lua` to change the background darkness:
  - `#080808` = very dark (near black)
  - `#121212` = dark
  - `#1c1c1c` = dark grey (current)
  - `#262626` = medium-dark (original default)