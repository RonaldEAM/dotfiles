return {
  'tpope/vim-sleuth', -- detect tabstop/shiftwidth

  {
    'stevearc/oil.nvim',
    lazy = false,
    dependencies = { 'nvim-mini/mini.icons' },
    opts = { win_options = { signcolumn = 'yes:2' } },
    keys = { { '-', '<CMD>Oil<CR>', desc = 'Open parent directory' } },
  },
  { 'refractalize/oil-git-status.nvim', dependencies = { 'stevearc/oil.nvim' }, opts = {} },

  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
  },

  { 'windwp/nvim-autopairs', event = 'InsertEnter', opts = {} },

  {
    'chrisgrieser/nvim-chainsaw',
    opts = {
      logStatements = {
        variableLog = { javascript = 'console.log("{{var}} :>>", {{var}});' },
        objectLog = { javascript = 'console.log("{{var}} :>>", JSON.stringify({{var}}, null, 2))' },
      },
    },
    keys = {
      { '<leader>lv', function() require('chainsaw').variableLog() end, desc = '[L]og [V]ariable' },
      { '<leader>lo', function() require('chainsaw').objectLog() end, desc = '[L]og [O]bject' },
    },
  },
}
