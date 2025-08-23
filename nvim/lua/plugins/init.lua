return {
  { 'plenary.nvim' },

  { 'nvchad-base46' },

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
    event = 'BufEnter',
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
    'neo-tree.nvim',
    cmd = { 'Neotree' },
    after = function()
      require('configs.neo-tree')
    end,
  },

  {
    'which-key.nvim',
    cmd = { 'WhichKey' },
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
