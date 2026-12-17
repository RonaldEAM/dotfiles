return {
  {
    'ellisonleao/gruvbox.nvim',
    lazy = false,
    priority = 1000, -- load before other start plugins
    opts = { contrast = '' }, -- '' = medium
    config = function(_, opts)
      require('gruvbox').setup(opts)
      vim.o.background = 'dark'
      vim.cmd.colorscheme 'gruvbox'
    end,
  },

  {
    'nvim-mini/mini.icons',
    lazy = true,
    config = function()
      require('mini.icons').setup()
      MiniIcons.mock_nvim_web_devicons() -- plugins asking for nvim-web-devicons get mini.icons
    end,
  },

  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    dependencies = { 'nvim-mini/mini.icons' },
    opts = {
      options = {
        icons_enabled = true,
        theme = 'gruvbox',
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        always_divide_middle = true,
        globalstatus = false,
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = { { 'searchcount', maxcount = 999, timeout = 500 }, 'progress' },
        lualine_z = { 'location' },
      },
      inactive_sections = {
        lualine_c = { 'filename' },
        lualine_x = { 'location' },
      },
    },
  },

  { 'j-hui/fidget.nvim', event = 'LspAttach', opts = {} }, -- LSP progress
}
