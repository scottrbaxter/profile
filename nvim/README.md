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

## Sidebar width

- Controlled by `signcolumn` and `foldcolumn` options in `lua/config/options.lua`
- `signcolumn = "auto"` - automatically adjusts width based on content (narrowest when empty, expands for signs)
- `signcolumn = "number"` - combines signs with line numbers (may still have padding)
- `signcolumn = "no"` - hides sign column completely (narrowest, but no git/diagnostic signs)
- `foldcolumn = "0"` - hides fold column completely (use string "0", not number 0)
- Line numbers width is determined by the maximum line number in the file
- Git signs, diagnostics, and other plugins may add width when active
- Current setting: `signcolumn = "auto"` for narrowest sidebar that expands only when signs are present

## Colorscheme

- Custom LazyVim colorscheme based on space-vim-theme dark colors
- Defined in `lua/plugins/colorscheme.lua` using `vim.api.nvim_set_hl`
- Uses exact color values from `~/development/scottrbaxter/space-vim-theme/colors/space_vim_theme.vim`
- Includes: background colors, syntax highlighting, UI elements, diagnostics, git signs
- Lualine theme uses LazyVim defaults (can be customized in `lua/plugins/lualine.lua` if needed)
- To adjust colors, edit the `colors` table in `lua/plugins/colorscheme.lua`
- Background darkness: controlled by `vim.g.space_vim_dark_background` in `lua/config/options.lua` (234 = darkest, 235 = default)
- **Transparency**: Enabled via `lua/config/transparency.lua` which sets the main editor background (`Normal`) to `NONE` to allow terminal transparency to show through. The sidebar, status bar, and visual selection keep their solid backgrounds from the colorscheme for visual separation and functionality. Requires terminal transparency to be enabled in your terminal emulator settings (iTerm2, Alacritty, kitty, etc.). The `pumblend` and `winblend` options in `lua/config/options.lua` control popup/floating window transparency separately.