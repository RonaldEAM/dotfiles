-- Language servers use Neovim's built-in vim.lsp.config / vim.lsp.enable.
-- nvim-lspconfig only supplies default server configs; mason installs servers and
-- mason-lspconfig enables every installed one automatically.

-- Installed by mason and enabled automatically
local mason_servers = { 'vtsls', 'pyright', 'lua_ls', 'biome', 'html' }
-- Installed outside mason (rustup, Homebrew llvm); enabled only when present
local system_servers = { rust_analyzer = 'rust-analyzer', clangd = 'clangd' }

local function on_attach(event)
  local map = function(keys, func, desc, mode)
    vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
  end
  local picker = function(name)
    return function()
      Snacks.picker[name]()
    end
  end

  map('gd', picker 'lsp_definitions', '[G]oto [D]efinition')
  map('gr', picker 'lsp_references', '[G]oto [R]eferences')
  map('gI', picker 'lsp_implementations', '[G]oto [I]mplementation')
  map('<leader>D', picker 'lsp_type_definitions', 'Type [D]efinition')
  map('<leader>ds', picker 'lsp_symbols', '[D]ocument [S]ymbols')
  map('<leader>ws', picker 'lsp_workspace_symbols', '[W]orkspace [S]ymbols')
  map('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
  map('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })
  map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
  -- [d / ]d for diagnostics are Neovim defaults

  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if client and client:supports_method('textDocument/inlayHint', event.buf) then
    map('<leader>th', function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
    end, '[T]oggle Inlay [H]ints')
  end
end

return {
  {
    'folke/lazydev.nvim', -- Lua LSP knows about the Neovim API
    ft = 'lua',
    opts = { library = { { path = '${3rd}/luv/library', words = { 'vim%.uv' } } } },
  },

  { 'mason-org/mason.nvim', cmd = 'Mason', opts = {} },

  {
    'WhoIsSethDaniel/mason-tool-installer.nvim', -- formatters and linters
    dependencies = { 'mason-org/mason.nvim' },
    event = 'VeryLazy',
    opts = { ensure_installed = { 'stylua', 'prettierd', 'markdownlint' } },
  },

  {
    'neovim/nvim-lspconfig',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = {
      'mason-org/mason.nvim',
      'saghen/blink.cmp',
      {
        'mason-org/mason-lspconfig.nvim',
        opts = {
          ensure_installed = mason_servers,
          -- stylua is installed for formatting (conform), not as a language server
          automatic_enable = { exclude = { 'stylua' } },
        },
      },
    },
    config = function()
      vim.lsp.config('*', { capabilities = require('blink.cmp').get_lsp_capabilities() })
      vim.lsp.config('lua_ls', {
        settings = { Lua = { completion = { callSnippet = 'Replace' } } },
      })

      for name, cmd in pairs(system_servers) do
        if vim.fn.executable(cmd) == 1 then
          vim.lsp.enable(name)
        end
      end

      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
        callback = on_attach,
      })
    end,
  },
}
