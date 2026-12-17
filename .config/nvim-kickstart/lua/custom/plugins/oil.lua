return {
  {
    'stevearc/oil.nvim',
    opts = {},
    lazy = false,
    dependencies = { { 'echasnovski/mini.icons', opts = {} } },
    config = function()
      require('oil').setup {
        win_options = {
          signcolumn = 'yes:2',
        },
      }
      vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
    end,
  },
  {
    'refractalize/oil-git-status.nvim',
    opts = {},
  },
}
