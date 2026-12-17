return {
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      on_attach = function(bufnr)
        local gs = require 'gitsigns'
        local function map(mode, l, r, desc)
          vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
        end

        -- Navigation (respects diff mode)
        map('n', ']h', function()
          if vim.wo.diff then
            vim.cmd.normal { ']h', bang = true }
          else
            gs.nav_hunk 'next'
          end
        end, 'Jump to next git [h]unk')
        map('n', '[h', function()
          if vim.wo.diff then
            vim.cmd.normal { '[h', bang = true }
          else
            gs.nav_hunk 'prev'
          end
        end, 'Jump to previous git [h]unk')

        -- Actions
        map('v', '<leader>hs', function() gs.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [s]tage hunk')
        map('v', '<leader>hr', function() gs.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [r]eset hunk')
        map('n', '<leader>hs', gs.stage_hunk, 'git [s]tage hunk')
        map('n', '<leader>hr', gs.reset_hunk, 'git [r]eset hunk')
        map('n', '<leader>hS', gs.stage_buffer, 'git [S]tage buffer')
        map('n', '<leader>hu', gs.stage_hunk, 'git [u]ndo stage hunk') -- stage_hunk toggles on a staged hunk
        map('n', '<leader>hR', gs.reset_buffer, 'git [R]eset buffer')
        map('n', '<leader>hp', gs.preview_hunk, 'git [p]review hunk')
        map('n', '<leader>hb', gs.blame_line, 'git [b]lame line')
        map('n', '<leader>hd', gs.diffthis, 'git [d]iff against index')
        map('n', '<leader>hD', function() gs.diffthis '@' end, 'git [D]iff against last commit')

        -- Toggles
        map('n', '<leader>tb', gs.toggle_current_line_blame, '[T]oggle git show [b]lame line')
        map('n', '<leader>tD', gs.preview_hunk_inline, '[T]oggle git show [D]eleted (inline preview)')
      end,
    },
  },

  {
    'tpope/vim-fugitive',
    cmd = { 'G', 'Git', 'Gedit', 'Gclog' },
    keys = {
      { '<leader>gs', '<cmd>G<CR>', desc = '[G]it [S]tatus' },
      { '<leader>gl', '<cmd>0Gclog<CR>', desc = '[G]it [L]og (file)' },
      { '<leader>ge', '<cmd>Gedit<CR>', desc = '[G]it [E]dit' },
    },
  },
}
