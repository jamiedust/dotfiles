--
-- init.lua
--

-- base settings
local o = vim.o
local opt = vim.opt

o.backup = true
o.backupdir = '/private/tmp'
o.dir = '/private/tmp'

o.backspace = 'indent,eol,start'

o.tabstop = 2
o.shiftwidth = 2
o.smarttab = true
o.expandtab = true

o.autoindent = true
o.smartindent = true
o.cindent = true

o.ignorecase = true
o.smartcase = true

o.ruler = true
o.cursorline = true
o.linebreak = true
o.number = true
o.relativenumber = true
o.termguicolors = true
o.completeopt = 'menu,menuone,preview,noselect,noinsert,fuzzy,nosort'
o.cmdheight = 1

opt.shortmess:append('a')

o.splitright = true
o.splitbelow = true

o.hidden = true
o.clipboard = 'unnamed'

-- disabled built-ins
local g = vim.g

g.loaded_gzip = 1
g.loaded_matchit = 1
g.loaded_matchparen = 1
g.loaded_tarPlugin = 1
g.loaded_tohtml = 1
g.loaded_tutor = 1
g.loaded_zipPlugin = 1
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

--
-- Enable Nvim experimental messaging UI
--
require('vim._core.ui2').enable({
  enable = true,
  msg = {
    targets = {
      default = 'cmd', -- most messages inline
      emsg = 'pager', -- errors go to pager
      progress = 'pager', -- LSP progress to pager
      bufwrite = 'msg', -- write confirmations ephemeral
    },
  },
  cmd = { height = 0.5 },
  dialog = { height = 0.5 },
  msg = { height = 0.3, timeout = 5000 },
  pager = { height = 0.999 },
})

--
-- Plugins, managed by vim.pack (lockfile: nvim-pack-lock.json)
-- Update with `:lua vim.pack.update()`, review, then `:write` to confirm
--

-- Build hooks. Defined before vim.pack.add so they also run on first install
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
    end
  end,
})

local gh = 'https://github.com/'

vim.pack.add({
  gh .. 'folke/snacks.nvim',
  gh .. 'navarasu/onedark.nvim',
  { src = gh .. 'nvim-treesitter/nvim-treesitter', version = 'main' },
  gh .. 'nvim-tree/nvim-web-devicons',
  gh .. 'catgoose/nvim-colorizer.lua',
  gh .. 'lewis6991/gitsigns.nvim',
  gh .. 'folke/which-key.nvim',
  gh .. 'nvim-lualine/lualine.nvim',
  gh .. 'farmergreg/vim-lastplace',
  { src = gh .. 'kylechui/nvim-surround', version = vim.version.range('^4.0.0') },
  gh .. 'unblevable/quick-scope',
  gh .. 'andymass/vim-matchup',
  gh .. 'chrisgrieser/nvim-spider',
  gh .. 'MagicDuck/grug-far.nvim',
  gh .. 'neovim/nvim-lspconfig',
  gh .. 'hrsh7th/nvim-cmp',
  gh .. 'hrsh7th/cmp-nvim-lsp',
  gh .. 'hrsh7th/cmp-vsnip',
  gh .. 'hrsh7th/vim-vsnip',
  gh .. 'stevearc/conform.nvim',
  gh .. 'mfussenegger/nvim-lint',
}, { confirm = false })

require('plugins.snacks') -- always first, other modules use Snacks helpers
require('plugins.interface')
require('plugins.editor')
require('plugins.navigation')
require('plugins.lsp')
require('plugins.codequality')
