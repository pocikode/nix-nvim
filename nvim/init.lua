vim.loader.enable()
vim.g.base46_cache = vim.fn.stdpath('data') .. '/base46/'
vim.g.mapleader = ' '

require('lz.n').load('plugins')
-- require('base46').load_all_highlights()

-- nvchad base46 load theme
dofile(vim.g.base46_cache .. 'defaults')
dofile(vim.g.base46_cache .. 'statusline')

require('options')
require('autocmds')

vim.schedule(function()
  require('mappings')
end)
