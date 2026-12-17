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
      require('nvim-treesitter').install(parsers)
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(args)
          -- pcall: filetypes without a parser just keep regex highlighting
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
