-- Keymaps migrated from LunarVim config (~/.config/lvim/config.lua)
-- Original used :nmap/:vmap (recursive) inside a vim.cmd block; here they are
-- ported 1:1 with vim.keymap.set. Order is preserved where overrides matter
-- (e.g. <Up>/<Down> are first mapped for all modes, then normal-mode-only
-- variants override them later, same as the original).

-- was: lvim.keys.normal_mode["<C-s>"] = ":w<cr>"
vim.keymap.set("n", "<C-s>", "<cmd>w<CR>", { desc = "Save" })

-- was: map <Down> gj / map <Up> gk (display-line based navigation)
vim.keymap.set({ "n", "v", "s", "o" }, "<Down>", "gj", { desc = "Down (display line)" })
vim.keymap.set({ "n", "v", "s", "o" }, "<Up>", "gk", { desc = "Up (display line)" })

-- was: map <S-u> <C-r>
vim.keymap.set({ "n", "v", "s", "o" }, "<S-u>", "<C-r>", { desc = "Paste register" })

-- was: nmap gg gg^ (first line, first non-blank)
vim.keymap.set("n", "gg", "gg^", { desc = "First line, first non-blank" })

-- was: nmap v ve (visual-select to end of word)
vim.keymap.set("n", "v", "ve", { desc = "Visual select word" })

-- was: nmap <space>r gcc / vmap <space>r gcc<esc> (comment.nvim toggle)
-- now: mini.comment toggle (same workflow: <space>r toggles comment on line/selection)
vim.keymap.set("n", "<space>r", function()
  return MiniComment.operator() .. "_"
end, { expr = true, desc = "Comment toggle (line)" })
vim.keymap.set("x", "<space>r", function()
  return MiniComment.operator()
end, { expr = true, desc = "Comment toggle (selection)" })

-- was: nmap <space>q :q<CR> / nnoremap q :q<CR> / nnoremap <space>Q :q!<CR> / nnoremap Q :q<CR>
-- NOTE: `q` and `Q` in normal mode shadow macro recording / Ex mode (as before).
vim.keymap.set("n", "<space>q", "<cmd>q<CR>", { desc = "Quit" })
vim.keymap.set("n", "q", "<cmd>q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<space>Q", "<cmd>q!<CR>", { desc = "Quit!" })
vim.keymap.set("n", "Q", "<cmd>q<CR>", { desc = "Quit" })

-- was: nmap <space>w :w<CR>
-- NOTE: no desc — prevents which-key from creating a "Write" group at <leader>w
vim.keymap.set("n", "<space>w", "<cmd>w<CR>")

-- was: nmap <Up> <Up>^ / nmap <Down> <Down>^
vim.keymap.set("n", "<Up>", "<Up>^", { desc = "Up + first non-blank" })
vim.keymap.set("n", "<Down>", "<Down>^", { desc = "Down + first non-blank" })

-- was: nmap <S-C-Left> <C-W>h / nmap <S-C-Right> <C-W>l
vim.keymap.set("n", "<S-C-Left>", "<C-W>h", { desc = "Window left" })
vim.keymap.set("n", "<S-C-Right>", "<C-W>l", { desc = "Window right" })

-- was: nmap <S-Up> V<Up>^ / nmap <S-Down> V<Down>^
vim.keymap.set("n", "<S-Up>", "V<Up>^", { desc = "Visual select up" })
vim.keymap.set("n", "<S-Down>", "V<Down>^", { desc = "Visual select down" })

-- was: vmap <S-Up> <Up> / vmap <S-Down> <Down> / vmap <S-Left> < / vmap <S-Right> >
vim.keymap.set("x", "<S-Up>", "<Up>", { desc = "Extend up" })
vim.keymap.set("x", "<S-Down>", "<Down>", { desc = "Extend down" })
vim.keymap.set("x", "<S-Left>", "<", { desc = "Dedent" })
vim.keymap.set("x", "<S-Right>", ">", { desc = "Indent" })

-- was: nmap <S-Left> << / nmap <S-Right> >>
vim.keymap.set("n", "<S-Left>", "<<", { desc = "Dedent" })
vim.keymap.set("n", "<S-Right>", ">>", { desc = "Indent" })

-- was: nmap ` v~
vim.keymap.set("n", "`", "v~", { desc = "Toggle case (visual)" })

-- was: nmap <space>f :StripWhitespace<CR> (vim-better-whitespace)
vim.keymap.set("n", "<space>f", "<cmd>StripWhitespace<CR>", { desc = "Fix Whitespace" })

-- was: nnoremap <C-Up>/<C-k>/<C-Down>/<C-j> :m .-2/.+1<CR>== (move lines)
vim.keymap.set("n", "<C-Up>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<C-k>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<C-Down>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<C-j>", "<cmd>m .+1<CR>==", { desc = "Move line down" })

-- was: vnoremap <C-Down>/<C-Up>/<C-j>/<C-k> :m '>+1/<-2<CR>gv=gv (move selection)
vim.keymap.set("x", "<C-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("x", "<C-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("x", "<C-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("x", "<C-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- was: vmap ' S' / vmap " S" / vmap [ S[ / vmap ] S] / vmap } S} / vmap { S{ /
--      vmap ( S( / vmap ) S) / vmap ` S`  (vim-surround xmap S workflow)
-- now: mini.surround — types the `gsa` add mapping + char, so the char is
-- consumed by its getcharstr prompt (single keystroke, same as before).
for _, char in ipairs({ "'", '"', "[", "]", "}", "{", "(", ")", "`" }) do
  vim.keymap.set("x", char, "gsa" .. char, { remap = true, desc = "Surround selection with " .. char })
end
-- vim-surround also mapped `S` in visual mode (prompt for surround char); keep it
vim.keymap.set("x", "S", function()
  MiniSurround.add("visual")
end, { desc = "Surround selection (prompt)" })

-- was: nmap <silent> <F3> :set invwrap<CR>:set wrap?<CR> / nmap W (same)
-- NOTE: `W` was a wrap-toggle in the old config, but wrap is already on <F3>,
-- so `W` is repurposed for save (per user request). <space>w also triggers
-- LazyVim's which-key "windows" group, which is why plain `W` is preferred.
vim.keymap.set("n", "<F3>", "<cmd>set invwrap<CR><cmd>set wrap?<CR>", { desc = "Toggle wrap" })
-- NOTE: `W` mapping removed — user wants <space>W for windows submenu (via which-key.lua),
-- and <space>w for save. No cross-over.

-- was: nmap <silent> t :Trouble document_diagnostics<CR>
-- NOTE: bare `t` shadows till-char motions (t/T) in normal mode, as before.
vim.keymap.set("n", "t", "<cmd>Trouble document_diagnostics<CR>", { desc = "Trouble diagnostics" })

-- was: xnoremap <expr> p 'pgv"'.v:register.'y`>' / P (sane paste-over-selection)
vim.keymap.set("x", "p", function()
  return "pgv\"" .. vim.v.register .. "y`>"
end, { expr = true, desc = "Paste (keep register)" })
vim.keymap.set("x", "P", function()
  return "Pgv\"" .. vim.v.register .. "y`>"
end, { expr = true, desc = "Paste (keep register)" })

-- was: nmap <M-Up> zk / nmap <M-Down> zj (fold navigation)
vim.keymap.set("n", "<M-Up>", "zk", { desc = "Fold prev" })
vim.keymap.set("n", "<M-Down>", "zj", { desc = "Fold next" })

-- was: nmap F zi (toggle fold)
vim.keymap.set("n", "F", "zi", { desc = "Toggle fold" })

-- was: vnoremap <leader>y :OSCYank<CR> (yank to macOS clipboard via OSC52)
vim.keymap.set("x", "<leader>y", "<cmd>OSCYank<CR>", { desc = "OSC52 yank" })

-- was: TextYankPost autocmd -> OSCYankRegister (moved to autocmds.lua)

-- which-key groups (was: lvim.builtin.which_key.mappings[...])
-- LazyVim auto-registers which-key groups from `desc`, so these are covered:
--   <space>P  Projects        (mapped below)
--   <space>r  Comment toggle   (above)
--   <space>Q  Quit!            (above)
--   <space>T  Trouble group    (below)
--   <space>d  neotest group    (below)
--   <space>F  Fix Whitespace   (above)
--   <space>k/j diagnostics prev/next (below)

-- was: which_key.mappings["P"] = { "<cmd>Telescope projects<CR>", "Projects" }
-- LazyVim uses snacks picker; mapped to recent files as the closest equivalent.
vim.keymap.set("n", "<space>P", function()
  Snacks.picker.recent()
end, { desc = "Projects" })

-- was: which_key.mappings["Th"/"Tp"] = TSHighlightCapturesUnderCursor / TSPlaygroundToggle
vim.keymap.set("n", "<space>Th", "<cmd>TSHighlightCapturesUnderCursor<CR>", { desc = "Highlight" })
vim.keymap.set("n", "<space>Tp", "<cmd>TSPlaygroundToggle<CR>", { desc = "Playground" })

-- was: which_key.mappings["k"/"j"] = diagnostic goto prev/next
vim.keymap.set("n", "<space>k", function()
  vim.diagnostic.goto_prev()
end, { desc = "Goto Prev Diagnostic" })
vim.keymap.set("n", "<space>j", function()
  vim.diagnostic.goto_next()
end, { desc = "Goto Next Diagnostic" })

-- was: which_key.mappings["t"] = Trouble group (d/f/l/q/r/w)
vim.keymap.set("n", "<space>td", "<cmd>Trouble document_diagnostics<cr>", { desc = "Diagnostics" })
vim.keymap.set("n", "<space>tf", "<cmd>Trouble lsp_definitions<cr>", { desc = "Definitions" })
vim.keymap.set("n", "<space>tl", "<cmd>Trouble loclist<cr>", { desc = "LocationList" })
vim.keymap.set("n", "<space>tq", "<cmd>Trouble quickfix<cr>", { desc = "QuickFix" })
vim.keymap.set("n", "<space>tr", "<cmd>Trouble lsp_references<cr>", { desc = "References" })
vim.keymap.set("n", "<space>tw", "<cmd>Trouble workspace_diagnostics<cr>", { desc = "Diagnostics" })

-- was: which_key.mappings["dm"/"dM"/"df"/"dF"/"dS"] = neotest run/summary
vim.keymap.set("n", "<space>dm", function()
  require("neotest").run.run()
end, { desc = "Test Method" })
vim.keymap.set("n", "<space>dM", function()
  require("neotest").run.run({ strategy = "dap" })
end, { desc = "Test Method DAP" })
vim.keymap.set("n", "<space>df", function()
  require("neotest").run.run({ vim.fn.expand("%") })
end, { desc = "Test Class" })
vim.keymap.set("n", "<space>dF", function()
  require("neotest").run.run({ vim.fn.expand("%"), strategy = "dap" })
end, { desc = "Test Class DAP" })
vim.keymap.set("n", "<space>dS", function()
  require("neotest").summary.toggle()
end, { desc = "Test Summary" })
