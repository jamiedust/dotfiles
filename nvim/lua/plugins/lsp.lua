--
-- LSP servers and completion
--

-- Completion

local cmp = require('cmp')

cmp.setup({
  sources = {
    { name = 'nvim_lsp' },
    { name = 'vsnip' },
  },
  snippet = {
    expand = function(args)
      vim.fn['vsnip#anonymous'](args.body)
    end,
  },
  mapping = {
    ['<Up>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
    ['<Down>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
    ['<Tab>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
    ['<Enter>'] = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = true }),
    ['<Esc>'] = cmp.mapping.close(),
  },
})

-- Diagnostics

local signs = { Error = ' ', Warn = ' ', Hint = '', Info = ' ' }

for type, icon in pairs(signs) do
  local hl = 'DiagnosticSign' .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

vim.diagnostic.config({
  underline = true,
  signs = true,
  update_in_insert = false,
  virtual_text = false,
  severity_sort = true,
})

vim.o.updatetime = 750

vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
  callback = function()
    vim.diagnostic.open_float({ focusable = false })
  end,
})

-- Key maps

Snacks.keymap.set('n', 'K', vim.lsp.buf.hover, {
  lsp = { method = 'textDocument/hover' },
  desc = 'Hover',
})

-- Servers (configs come from nvim-lspconfig)

local default_capabilities = require('cmp_nvim_lsp').default_capabilities(vim.lsp.protocol.make_client_capabilities())

for _, server in ipairs({ 'ts_ls', 'eslint', 'oxlint', 'pyright', 'gopls', 'lua_ls' }) do
  vim.lsp.config(server, { capabilities = default_capabilities })
  vim.lsp.enable(server)
end

-- lua_ls: completion and diagnostics only, stylua does the formatting
local config_dir = vim.uv.fs_realpath(vim.fn.stdpath('config'))

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      format = { enable = false },
    },
  },
  -- When editing this config, make the server aware of Neovim's runtime and the Snacks global
  on_init = function(client)
    local root = client.workspace_folders and client.workspace_folders[1].name
    if not root or vim.uv.fs_realpath(root) ~= config_dir then
      return
    end

    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        version = 'LuaJIT',
        path = { 'lua/?.lua', 'lua/?/init.lua' },
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.api.nvim_get_runtime_file('lua/snacks', false)[1],
          vim.api.nvim_get_runtime_file('lua/lspconfig', false)[1],
        },
      },
    })
  end,
})
