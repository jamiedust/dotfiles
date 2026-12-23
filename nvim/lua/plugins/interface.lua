--
-- User Interface enhancements
--

-- One Dark Theme

require('onedark').setup({
  diagnostics = {
    darker = false,
  },
})

require('onedark').load()

-- Tree-sitter syntax highlighting

require('nvim-treesitter.config').setup({
  ensure_installed = {
    'bash',
    'python',
    'go',
    'comment',
    'lua',
    'markdown',
    'markdown_inline',
    'css',
    'html',
    'javascript',
    'typescript',
    'tsx',
    'yaml',
    'json',
  },
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
})

-- Highlight CSS colours

require('colorizer').setup({})

-- Highlight lines with uncommitted changes

require('gitsigns').setup({
  signs = {
    add = { text = '│' },
    change = { text = '│' },
    delete = { text = '│' },
    topdelete = { text = '│' },
    changedelete = { text = '│' },
  },
})

-- Help remember keybinds (discovery only: reads `desc` from maps set with Snacks.keymap.set)

require('which-key').setup({
  plugins = {
    marks = false,
    registers = false,
    presets = {
      operators = false,
      motions = true,
      text_objects = true,
      windows = true,
      nav = true,
    },
  },
})

-- Statusline component

require('lualine').setup({
  options = {
    theme = 'onedark',
    component_separators = { left = '', right = '' },
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff' },
    lualine_c = {
      {
        'filename',
        file_status = true,
        path = 3,
      },
    },
    lualine_x = { 'encoding', 'fileformat' },
    lualine_y = { 'filetype' },
    lualine_z = { 'location' },
  },
  tabline = {
    lualine_a = { 'buffers' },
    lualine_x = {
      {
        'diagnostics',
        sources = { 'nvim_lsp', 'nvim_diagnostic' },
        update_in_insert = true,
      },
    },
  },
})
