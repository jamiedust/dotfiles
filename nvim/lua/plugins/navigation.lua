--
-- Project navigation and searching
-- (picker and explorer options are in lua/plugins/snacks.lua)
--

require('grug-far').setup({})

local map = Snacks.keymap.set

map('n', '<C-P>', function()
  Snacks.picker.files()
end, { desc = 'Find files' })

map('n', '<Leader>g', function()
  Snacks.picker.grep()
end, { desc = 'Grep' })

map('n', '<Leader>f', function()
  Snacks.picker.lines()
end, { desc = 'Search current buffer' })

map('n', ';', function()
  Snacks.picker.buffers()
end, { desc = 'Buffers' })

map('n', 'gr', function()
  Snacks.picker.lsp_references()
end, { nowait = true, desc = 'References' })

map('n', 'gi', function()
  Snacks.picker.lsp_implementations()
end, { desc = 'Implementations' })

map('n', 'gd', function()
  Snacks.picker.lsp_definitions()
end, { desc = 'Definitions' })

map('n', 'gt', function()
  Snacks.picker.lsp_type_definitions()
end, { desc = 'Type definitions' })

map('n', '<C-n>', function()
  Snacks.explorer()
end, { desc = 'Toggle file explorer' })

map('n', '<C-f>', function()
  Snacks.explorer.reveal()
end, { desc = 'Reveal current file in explorer' })

map('n', '<Leader>q', function()
  require('grug-far').toggle_instance({ instanceName = 'far', staticTitle = 'Find and Replace' })
end, { desc = 'Toggle find and replace' })
