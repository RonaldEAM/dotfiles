-- Headless smoke test for this config.
-- Usage (from tests/fixtures):
--   NVIM_APPNAME=nvim-kickstart nvim --headless "+luafile ../smoke.lua" sample.ts
-- Exits 0 when every check passes; prints "FAIL: <check>: <reason>" and exits 1 otherwise.

-- Headless runs have no UI; plugins that set up on UIEnter (snacks) need it fired.
vim.api.nvim_exec_autocmds('UIEnter', {})

local buf = vim.api.nvim_get_current_buf()
local ft = vim.bo[buf].filetype
local expected_server = ({ typescript = 'vtsls', lua = 'lua_ls', python = 'pyright' })[ft]
local ts_filetypes = { typescript = true, lua = true, python = true, go = true }

local function attached(name)
  return #vim.lsp.get_clients { bufnr = buf, name = name } > 0
end

if expected_server then
  vim.wait(20000, function()
    return attached(expected_server)
  end, 200)
  vim.wait(500)
elseif ft == 'go' then
  -- go is not in the pre-installed parser list: it must be auto-installed on open
  vim.wait(120000, function()
    return vim.treesitter.highlighter.active[buf] ~= nil
  end, 500)
else
  vim.wait(2000)
end

local function all(list, pred, what)
  for _, item in ipairs(list) do
    if not pred(item) then
      return what .. ' ' .. item
    end
  end
  return true
end

local checks = {
  {
    'no_bad_messages',
    function()
      local msgs = vim.api.nvim_exec2('messages', { output = true }).output
      for _, bad in ipairs { 'deprecated', 'Error', 'E5108', 'warning' } do
        if msgs:find(bad, 1, true) then
          return 'messages contain "' .. bad .. '": ' .. msgs:gsub('\n', ' | ')
        end
      end
      return true
    end,
  },
  {
    'present',
    function()
      return all({ 'oil', 'gitsigns', 'conform', 'lint', 'lualine' }, function(m)
        return (pcall(require, m))
      end, 'cannot require')
    end,
  },
  {
    'absent',
    function()
      return all({ 'telescope', 'cmp', 'luasnip', 'supermaven-nvim', 'neoscroll' }, function(m)
        return not pcall(require, m)
      end, 'still loadable:')
    end,
  },
  {
    'keymaps',
    function()
      local lhs = { '<leader>sf', '<leader>sg', '<leader><leader>', '-', '<leader>gs', '<leader>lv', '<leader>f', '<leader>q' }
      return all(lhs, function(k)
        return vim.fn.maparg(k, 'n') ~= ''
      end, 'missing keymap')
    end,
  },
  {
    'lsp_attached',
    function()
      if not expected_server or attached(expected_server) then
        return true
      end
      return expected_server .. ' not attached'
    end,
  },
  {
    'colorscheme',
    function()
      return vim.g.colors_name == 'gruvbox' or ('colors_name = ' .. tostring(vim.g.colors_name))
    end,
  },
  {
    'picker',
    function()
      local ok = pcall(require, 'snacks')
      return (ok and Snacks.config.picker and Snacks.config.picker.enabled == true) or 'snacks.picker not enabled'
    end,
  },
  {
    'ui_select',
    function()
      return vim.ui.select == Snacks.picker.select or 'vim.ui.select is not Snacks.picker.select'
    end,
  },
  {
    'formatter_prettier_project',
    function()
      -- A project with only a .prettierrc must format with prettierd, not biome
      local dir = vim.fn.tempname()
      vim.fn.mkdir(dir, 'p')
      vim.fn.writefile({ '{}' }, dir .. '/.prettierrc')
      local b = vim.fn.bufadd(dir .. '/x.ts')
      vim.fn.bufload(b)
      vim.bo[b].filetype = 'typescript'
      local names = vim.tbl_map(function(f)
        return f.name
      end, require('conform').list_formatters_to_run(b))
      vim.api.nvim_buf_delete(b, { force = true })
      vim.fn.delete(dir, 'rf')
      return names[1] == 'prettierd' or ('formatters: ' .. table.concat(names, ','))
    end,
  },
  {
    'diagnostic_jump_float',
    function()
      local jump = vim.diagnostic.config().jump
      return (jump and type(jump.on_jump) == 'function') or 'no jump.on_jump: ]d/[d will not open the float'
    end,
  },
  {
    'blink',
    function()
      return (pcall(require, 'blink.cmp')) or 'cannot require blink.cmp'
    end,
  },
  {
    'lsp_keymaps',
    function()
      if not expected_server then
        return true
      end
      return all({ 'gd', 'gr', '<leader>rn', '<leader>ca' }, function(k)
        local m = vim.fn.maparg(vim.keycode(k), 'n', false, true)
        return m.buffer == 1
      end, 'no buffer-local keymap')
    end,
  },
  {
    'servers_enabled',
    function()
      return all({ 'vtsls', 'pyright', 'lua_ls', 'biome', 'html' }, function(s)
        return vim.lsp.is_enabled(s)
      end, 'server not enabled:')
    end,
  },
  {
    'treesitter',
    function()
      if not ts_filetypes[ft] then
        return true
      end
      return vim.treesitter.highlighter.active[buf] ~= nil or ('no treesitter highlighting for ' .. ft)
    end,
  },
}

local failed = 0
for _, c in ipairs(checks) do
  local ok, res = pcall(c[2])
  if not ok or res ~= true then
    failed = failed + 1
    io.stdout:write('FAIL: ' .. c[1] .. ': ' .. tostring(res) .. '\n')
  end
end
io.stdout:write(('%s: %d/%d checks passed\n'):format(vim.fn.expand '%', #checks - failed, #checks))
vim.cmd(failed == 0 and 'qa!' or 'cquit 1')
