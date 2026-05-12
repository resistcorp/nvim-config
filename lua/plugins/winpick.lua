return {
  's1n7ax/nvim-window-picker',
  name = 'window-picker',
  event = 'VeryLazy',
  version = '2.*',
  opts = {
    hint = 'floating-big-letter',
    selection_hl_group = 'DiffAdd',
    filter_rules = {
      include_current_win = true,
      bo = {
        filetype = { 'neo-tree', "neo-tree-popup", "notify", "quickfix" },
        buftype = { 'terminal' },
      },
    },
  },
}
