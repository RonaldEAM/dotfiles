-- nvim-treesitter `main`: installs parsers/queries only. Highlighting and indent
-- are Neovim built-ins, switched on per buffer below. Needs the tree-sitter CLI
-- (`brew "tree-sitter-cli"` in ~/Brewfile).
local parsers = {
  'bash', 'beancount', 'c', 'css', 'csv', 'diff', 'dockerfile', 'gitcommit', 'gitignore',
  'graphql', 'html', 'ini', 'javascript', 'json', 'lua', 'luadoc', 'markdown',
  'markdown_inline', 'proto', 'python', 'query', 'rust', 'terraform', 'toml', 'tsx',
  'typescript', 'vim', 'vimdoc', 'yaml',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'
      ts.install(parsers)

      local function start(buf)
        -- pcall: filetypes without a parser just keep regex highlighting
        if vim.api.nvim_buf_is_valid(buf) and pcall(vim.treesitter.start, buf) then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          local missing = lang and not vim.tbl_contains(ts.get_installed(), lang)
          if missing and vim.tbl_contains(ts.get_available(), lang) then
            -- Parser exists upstream but isn't installed yet: fetch it, then start
            ts.install(lang):await(vim.schedule_wrap(function()
              start(args.buf)
            end))
          else
            start(args.buf)
          end
        end,
      })
    end,
  },
}
