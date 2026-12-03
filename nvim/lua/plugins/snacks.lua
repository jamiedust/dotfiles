return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  keys = {
    {
      '<C-d>',
      function()
        Snacks.bufdelete.other()
      end,
      desc = 'Delete other buffers'
    },
    {
      '<leader>z',
      function()
        if Snacks.dim.enabled then Snacks.dim.disable() else Snacks.dim.enable() end
      end,
      desc = 'Toggle code dim'
    },
    {
      ']]',
        function()
          Snacks.words.jump(vim.v.count1)
        end,
        mode = { 'n', 't' },
        desc = 'Next reference'
      },
    {
      '[[',
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      mode = { 'n', 't' },
      desc = 'Previous reference'
    },
    {
      -- nvim-spider loads when these require it
      'e',
      "<cmd>lua require('spider').motion('w')<CR>",
      mode = { 'n', 'x', 'o' },
      desc = 'Next subword'
    },
    {
      'E',
      "<cmd>lua require('spider').motion('b')<CR>",
      mode = { 'n', 'x', 'o' },
      desc = 'Previous subword'
    }
  },
  opts = {
    bufdelete = { enabled = true },
    words = { enabled = true },
    image = { enabled = true },
  }
}
