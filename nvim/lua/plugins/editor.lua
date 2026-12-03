--
-- Enhancements to core editor functionality
--

return {
  {
    -- Jump to last position on file open
    'farmergreg/vim-lastplace'
  },
  {
    -- Manipulate surrounding pairs of quotes or paranthesis
    'kylechui/nvim-surround',
    version = '^4.0.0'
  },
  {
    -- Highlight and repeat f / t / F / T jumps
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {
      modes = {
        search = { enabled = false },
        char = { enabled = true }
      }
    }
  },
  {
    -- Highlight matching % boundary
    'andymass/vim-matchup',
    event = { 'CursorMoved' },
    config = function()
      vim.g.matchup_matchparen_offscreen = {}
    end
  },
  {
    -- Adds camel and snake case aware motions
    -- Loads when the `e` / `E` maps in lua/plugins/snacks.lua require it
    'chrisgrieser/nvim-spider',
    lazy = true,
    opts = {}
  }
}
