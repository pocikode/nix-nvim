if vim.g.did_load_base46_plugin then
    return
end
vim.g.did_load_base46_plugin = true

require("base46").load_all_highlights()
