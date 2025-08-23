return {
  { 'plenary.nvim' },

  {
    'nvchad-base46',
    before = function()
      require('base46').load_all_highlights()
    end,
  },

  {
    'nvchad-ui',
    lazy = false,
    after = function()
      require('nvchad')
    end,
  },

  { 'volt' },
  { 'menu' },
  {
    'nvzone-minty',
    cmd = { 'Huefy', 'Shades' },
  },

  {
    'nvim-web-devicons',
    after = function()
      dofile(vim.g.base46_cache .. 'devicons')
      require('nvim-web-devicons').setup {
        override = require('nvchad.icons.devicons'),
      }
    end,
  },

  {
    'indent-blankline.nvim',
    after = function()
      dofile(vim.g.base46_cache .. 'blankline')

      local hooks = require('ibl.hooks')
      hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_space_indent_level)
      require('ibl').setup {
        indent = { char = '│', highlight = 'IblChar' },
        scope = { char = '│', highlight = 'IblScopeChar' },
      }

      dofile(vim.g.base46_cache .. 'blankline')
    end,
  },

  {
    'nvim-tree.lua',
    cmd = { 'NvimTreeToggle', 'NvimTreeFocus' },
    after = function()
      require('configs.nvimtree')
    end,
  },

  {
    'which-key.nvim',
    cmd = { 'WhichKey' },
    lazy = false,
    after = function()
      dofile(vim.g.base46_cache .. 'whichkey')
      require('which-key').setup {
        preset = 'helix',
      }
    end,
  },

  {
    'conform.nvim',
    after = function()
      require('configs.conform')
    end,
  },

  {
    'gitsigns.nvim',
    event = 'BufEnter',
    after = function()
      require('configs.gitsigns')
    end,
  },

  {
    'nvim-lspconfig',
    event = 'BufEnter',
    after = function()
      require('configs.lspconfig')
    end,
  },

  {
    'blink-cmp',
    event = 'BufEnter',
    after = function()
      require('configs.blink').setup_cmp()
    end,
  },

  {
    'nvim-autopairs',
    event = 'BufEnter',
    after = function()
      require('nvim-autopairs').setup {
        fast_wrap = {},
        disable_filetype = { 'TelescopePrompt', 'vim' },
      }
    end,
  },

  {
    'nvim-treesitter',
    event = 'BufEnter',
    cmd = { 'TSInstall', 'TSBufEnable', 'TSBufDisable', 'TSModuleInfo' },
    after = function()
      require('configs.treesitter')
    end,
  },
}
