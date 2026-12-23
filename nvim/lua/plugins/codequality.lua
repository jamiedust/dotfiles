--
-- Code quality: formatting and linting
--

-- Formatting

local webfmt = { 'oxfmt', 'prettierd', 'prettier', stop_after_first = true }

require('conform').setup({
  formatters_by_ft = {
    lua = { 'stylua' },
    go = { 'gofmt' },
    sql = { 'sql_formatter' },
    javascript = webfmt,
    javascriptreact = webfmt,
    typescript = webfmt,
    typescriptreact = webfmt,
    yaml = webfmt,
    css = webfmt,
    html = webfmt,
  },
  formatters = {
    sql_formatter = {
      prepend_args = { '--language', 'postgresql' },
    },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = 'fallback',
  },
})

-- Linting (LSP-based linters are in lsp.lua)

require('lint').linters_by_ft = {
  python = { 'mypy' },
}

vim.api.nvim_create_autocmd({ 'InsertLeave', 'BufWritePost' }, {
  callback = function()
    require('lint').try_lint(nil, { ignore_errors = true })
  end,
})
