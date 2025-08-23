-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

local function getNeooTreeWidth()
  for _, win in pairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.bo[vim.api.nvim_win_get_buf(win)].ft == 'neo-tree' then
      return vim.api.nvim_win_get_width(win)
    end
  end
  return 0
end

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = 'tokyonight',

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

-- M.nvdash = { load_on_startup = true }
M.ui = {
  tabufline = {
    lazyload = true,
    order = { 'neoTree', 'buffers', 'tabs', 'btns' },
    modules = {
      neoTree = function()
        local w = getNeooTreeWidth()
        return w == 0 and '' or '%#NeoTreeNormal#' .. string.rep(' ', w) .. '%#NeoTreeWinSeparator#' .. '│'
      end,
    },
  },
}

return M
