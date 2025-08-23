local base46 = require('base46')
local get_theme_tb = base46.get_theme_tb
local colors = get_theme_tb('base_30')
local theme_type = get_theme_tb('type')
local tune_color = require('base46.colors').change_hex_lightness

local neotree_base46 = {
  NeoTreeNormal = { bg = colors.darker_black },
  NeoTreeNormalNC = { bg = colors.darker_black },

  NeoTreeWinSeparator = {
    fg = colors.darker_black,
    bg = colors.darker_black,
  },

  NeoTreeFolderName = { fg = colors.folder_bg },
  NeoTreeFolderIcon = { fg = colors.folder_bg },
  NeoTreeOpenedFolderName = { fg = colors.folder_bg },
  NeoTreeEmptyFolderName = { fg = colors.folder_bg },

  NeoTreeFileName = { fg = colors.fg },
  NeoTreeFileNameOpened = { fg = colors.fg },

  NeoTreeFolderArrowOpen = { fg = colors.folder_bg },
  NeoTreeFolderArrowClosed = { fg = colors.grey_fg },

  NeoTreeGitDirty = { fg = colors.red },
  NeoTreeGitNew = { fg = colors.yellow },
  NeoTreeGitDeleted = { fg = colors.red },
  NeoTreeGitIgnored = { fg = colors.light_grey },

  NeoTreeIndentMarker = {
    fg = (theme_type == 'dark' and tune_color(colors.line, -2) or colors.one_bg2),
  },

  NeoTreeCursorLine = {
    bg = colors.black,
  },

  NeoTreeSpecialFile = {
    fg = colors.yellow,
    bold = true,
  },

  NeoTreeRootFolder = {
    fg = colors.red,
    bold = true,
  },

  NeoTreeDiagnosticErrorFileHL = { link = 'DiagnosticError' },
  NeoTreeDiagnosticErrorFolderHL = { link = 'DiagnosticError' },
  NeoTreeDiagnosticInfoFileHL = { link = 'DiagnosticNormal' },
  NeoTreeDiagnosticInfoFolderHL = { link = 'DiagnosticNormal' },
  NeoTreeDiagnosticWarnFileHL = { link = 'DiagnosticWarn' },
  NeoTreeDiagnosticWarnFolderHL = { link = 'DiagnosticWarn' },
  NeoTreeDiagnosticHintFileHL = { link = 'DiagnosticHint' },
  NeoTreeDiagnosticHintFolderHL = { link = 'DiagnosticHint' },

  NeoTreeWindowPicker = {
    fg = colors.red,
    bg = colors.black2,
  },
}

local options = {
  sources = { 'filesystem', 'buffers', 'git_status' },
  open_files_do_not_replace_types = { 'terminal', 'Trouble', 'trouble', 'qf', 'Outline' },
  filesystem = {
    bind_to_cwd = false,
    follow_current_file = { enabled = true },
    use_libuv_file_watcher = true,
  },
  indow = {
    mappings = {
      ['l'] = 'open',
      ['h'] = 'close_node',
      ['<space>'] = 'none',
      ['Y'] = {
        function(state)
          local node = state.tree:get_node()
          local path = node:get_id()
          vim.fn.setreg('+', path, 'c')
        end,
        desc = 'Copy Path to Clipboard',
      },
      ['P'] = { 'toggle_preview', config = { use_float = false } },
    },
  },
  default_component_configs = {
    indent = {
      with_expanders = true, -- if nil and file nesting is enabled, will enable expanders
      expander_collapsed = '',
      expander_expanded = '',
      expander_highlight = 'NeoTreeExpander',
    },
    git_status = {
      symbols = {
        unstaged = '󰄱',
        staged = '󰱒',
      },
    },
  },
}

local highlights = base46.extend_default_hl(neotree_base46, 'nvimtree')
local hl_str = base46.tb_2str(highlights)
base46.str_to_cache('neo-tree', hl_str)

require('neo-tree').setup(options)
