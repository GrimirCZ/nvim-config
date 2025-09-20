require('impatient')


require"lualine".setup {
  --options = {
  --  -- theme = 'molokai'
  --}
}
require"lsp-load"
require"Comment".setup{
  toggler = {
    line = '<leader>cc',
    block = '<leader>cb'
  }
}
-- require"plugins.gitsigns"
require"plugins.lspsaga"
require"plugins.cmp"
require"plugins.transparent"
require"plugins.glow"
require"plugins.actionspreview"

require"mason".setup()
