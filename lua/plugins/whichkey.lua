
local function pick_and_do(callback)
  local picker = require('window-picker')
  local window = picker.pick_window()
  if window then
    vim.api.nvim_set_current_win(window)
    callback()
  end
end

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
    { "<leader>be", "<cmd>Neotree reveal<cr>", desc = "focus dans l'arbre"},
    { "<leader>w", group = "Windows / Splits" },
    { "<leader>wg", function() pick_and_do(function() end) end, desc = "Go to window" },
    { "<leader>ws", function() pick_and_do(function() vim.cmd("split") end) end, desc = "Split horizontal" },
    { "<leader>wv", function() pick_and_do(function() vim.cmd("vsplit") end) end, desc = "Split vertical" },
    { "<leader>wd", ":bp<bar>sp<bar>bn<bar>bd<CR>", desc = "Close buffer, keep window" },
  },
}

