-- Autocommands migrated from LunarVim config (~/.config/lvim/config.lua)

-- was: vim.filetype.add({ extension = { tfvars = "conf", json = "jsonc" } })
vim.filetype.add({
  extension = {
    tfvars = "conf",
    json = "jsonc",
  },
})

-- was: lvim.autocommands = { BufWinEnter/BufRead/BufNewFile -> formatoptions-=c,r,o }
-- (newline under comment does not add comment; https://superuser.com/a/271024)
vim.api.nvim_create_autocmd({ "BufWinEnter", "BufRead", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("user_formatoptions", { clear = true }),
  pattern = "*",
  callback = function()
    -- was: setlocal formatoptions-=c formatoptions-=r formatoptions-=o
    vim.bo.formatoptions = vim.bo.formatoptions:gsub("[cro]", "")
  end,
})

-- was: linter automatically chooses underlying filetype for jinja2 templates
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = vim.api.nvim_create_augroup("user_j2_filetype", { clear = true }),
  pattern = "*.j2",
  callback = function()
    local fname = vim.fn.expand("%:t")
    local parts = vim.split(fname, "%.")
    if parts[#parts] == "j2" and #parts >= 2 then
      local ext = parts[#parts - 1]
      -- normalize common extensions to vim filetypes
      local ft_map = { yml = "yaml", sh = "bash", tf = "terraform" }
      vim.bo.filetype = ft_map[ext] or ext
    end
  end,
})

-- was: TextYankPost -> OSCYankRegister (yank to macOS clipboard via OSC52)
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("user_oscyank", { clear = true }),
  callback = function()
    if vim.v.event.operator == "y" and vim.v.event.regname == "" then
      vim.cmd("OSCYankRegister") -- use the last yank register
    end
  end,
})

-- was: git commit message line truncating character textwidth (default 72)
-- test: git init /tmp/testrepo && git -C /tmp/testrepo commit --allow-empty
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_gitcommit", { clear = true }),
  pattern = "gitcommit",
  callback = function()
    vim.opt_local.textwidth = 120 -- default is 72. disable entirely with 0
  end,
})
