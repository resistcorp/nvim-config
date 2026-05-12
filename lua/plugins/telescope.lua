local function telescope_window_picker(prompt_bufnr, method)
  local action_state = require("telescope.actions.state")
  local actions = require("telescope.actions")
  local entry = action_state.get_selected_entry()
  
  -- On ferme Telescope avant pour y voir clair
  actions.close(prompt_bufnr)
  
  local picker = require('window-picker')
  local window = picker.pick_window()
  
  if window then
    vim.api.nvim_set_current_win(window)
    if method == "split" then vim.cmd("split")
    elseif method == "vsplit" then vim.cmd("vsplit") end
    vim.cmd("edit " .. vim.fn.fnameescape(entry.path or entry.filename))
  end
end

return {
  'nvim-telescope/telescope.nvim', version = '*',
  dependencies = {
      'nvim-lua/plenary.nvim',
      -- optional but recommended
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  },
  mappings = {
    i = {
      ["<C-w>"] = function(pb) telescope_window_picker(pb, "edit") end,
      ["<C-s>"] = function(pb) telescope_window_picker(pb, "split") end,
      ["<C-v>"] = function(pb) telescope_window_picker(pb, "vsplit") end,
    },
  },
  config = function()
    local builtin = require('telescope.builtin')
    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
    vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
  end
}
