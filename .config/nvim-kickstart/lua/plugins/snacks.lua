local function pick(name, opts)
  return function()
    Snacks.picker[name](opts)
  end
end

return {
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    opts = {
      picker = { enabled = true, ui_select = true }, -- also used for vim.ui.select
      indent = { enabled = true },
      scroll = { enabled = true },
    },
    keys = {
      { '<leader>sh', pick 'help', desc = '[S]earch [H]elp' },
      { '<leader>sk', pick 'keymaps', desc = '[S]earch [K]eymaps' },
      { '<leader>sf', pick 'files', desc = '[S]earch [F]iles' },
      { '<leader>ss', pick 'pickers', desc = '[S]earch [S]elect picker' },
      { '<leader>sw', pick 'grep_word', desc = '[S]earch current [W]ord', mode = { 'n', 'x' } },
      { '<leader>sg', pick 'grep', desc = '[S]earch by [G]rep' },
      { '<leader>sd', pick 'diagnostics', desc = '[S]earch [D]iagnostics' },
      { '<leader>sr', pick 'resume', desc = '[S]earch [R]esume' },
      { '<leader>s.', pick 'recent', desc = '[S]earch Recent Files ("." for repeat)' },
      { '<leader><leader>', pick 'buffers', desc = '[ ] Find existing buffers' },
      { '<leader>/', pick 'lines', desc = '[/] Fuzzily search in current buffer' },
      { '<leader>s/', pick 'grep_buffers', desc = '[S]earch [/] in Open Files' },
      { '<leader>sn', pick('files', { cwd = vim.fn.stdpath 'config' }), desc = '[S]earch [N]eovim files' },
    },
  },
}
