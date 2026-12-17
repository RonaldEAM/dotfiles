-- See `:help option-list`
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = 'a'
opt.showmode = false -- shown in the statusline

-- Sync clipboard with the OS (scheduled: it can slow startup)
vim.schedule(function()
  opt.clipboard = 'unnamedplus'
end)

opt.breakindent = true
opt.wrap = false
opt.ignorecase = true
opt.smartcase = true
opt.signcolumn = 'yes'
opt.updatetime = 250
opt.timeoutlen = 300
opt.splitright = false
opt.splitbelow = false
opt.list = true
opt.listchars = 'tab:-->,multispace:·'
opt.inccommand = 'split'
opt.cursorline = true
opt.scrolloff = 10
opt.sidescrolloff = 10

-- Files
opt.undofile = true
opt.swapfile = false
opt.backup = false

-- Show diagnostics inline; ]d / [d also open the full message in a float
vim.diagnostic.config {
  virtual_text = true,
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false }
    end,
  },
}

-- vim: ts=2 sts=2 sw=2 et
