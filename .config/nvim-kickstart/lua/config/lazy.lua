-- Bootstrap lazy.nvim, then load every spec in lua/plugins/*.lua
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', 'https://github.com/folke/lazy.nvim.git', lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  { import = 'plugins' },
  -- TEMP (modernization in progress): old specs not yet replaced
  require 'kickstart.plugins.lspconfig',
  require 'kickstart.plugins.cmp',
  require 'kickstart.plugins.telescope',
  require 'kickstart.plugins.treesitter',
  require 'custom.plugins.snacks',
  require 'custom.plugins.supermaven',
}, {
  ui = { icons = {} }, -- Nerd Font icons
  change_detection = { notify = false },
})

-- vim: ts=2 sts=2 sw=2 et
