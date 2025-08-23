vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  callback = function(args)
    require('conform').format { bufnr = args.buf }
  end,
})

local options = {
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },

  formatters_by_ft = {
    lua = { 'stylua' },
    nix = { 'nixfmt-rfc-style' },
  },
}

require('conform').setup(options)
