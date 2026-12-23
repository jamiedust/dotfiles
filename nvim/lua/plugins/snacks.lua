--
-- snacks.nvim: buffer delete, LSP word highlights, dim, images, picker and explorer
-- (picker / explorer key maps are in lua/plugins/navigation.lua)
--

require('snacks').setup({
  bufdelete = { enabled = true },
  words = { enabled = true },
  image = { enabled = true },
  -- Opens the explorer when nvim is started on a directory
  explorer = { replace_netrw = true },
  picker = {
    -- Code actions and other select prompts use the snacks picker
    ui_select = true,
    sources = {
      files = {
        hidden = true,
        ignored = true,
        exclude = { 'dist', 'build', 'node_modules', '.git' },
      },
      explorer = {
        layout = {
          preset = 'default',
          preview = 'main',
          hidden = { 'input' },
        },
        formatters = {
          file = {
            icon_width = 2,
            git_status_hl = true,
            truncate = 'left',
          },
        },
        jump = { close = true },
        hidden = true,
        ignored = true,
        exclude = { 'node_modules', '.git' },
        diagnostics = false,
        watch = true,
        git_status = true,
      },
    },
  },
})

local map = Snacks.keymap.set

map('n', '<C-d>', function()
  Snacks.bufdelete.other()
end, { desc = 'Delete other buffers' })

map('n', '<leader>z', function()
  if Snacks.dim.enabled then
    Snacks.dim.disable()
  else
    Snacks.dim.enable()
  end
end, { desc = 'Toggle code dim' })

map({ 'n', 't' }, ']]', function()
  Snacks.words.jump(vim.v.count1)
end, { desc = 'Next reference' })

map({ 'n', 't' }, '[[', function()
  Snacks.words.jump(-vim.v.count1)
end, { desc = 'Previous reference' })
