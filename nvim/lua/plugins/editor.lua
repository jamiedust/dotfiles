--
-- Enhancements to core editor functionality
--

-- quick-scope: highlight jumpable characters after pressing f / t / F / T

vim.g.qs_highlight_on_keys = { 'f', 'F', 't', 'T' }

-- vim-matchup: highlight matching % boundary

vim.g.matchup_matchparen_offscreen = {}

-- nvim-spider: camel and snake case aware motions

require('spider').setup({})

Snacks.keymap.set({ 'n', 'x', 'o' }, 'e', "<cmd>lua require('spider').motion('w')<CR>", { desc = 'Next subword' })

Snacks.keymap.set({ 'n', 'x', 'o' }, 'E', "<cmd>lua require('spider').motion('b')<CR>", { desc = 'Previous subword' })
