vim.g.mapleader = " "
-- Neo-tree
vim.keymap.set('n', '<leader>e', ':Neotree toggle left<CR>', { desc = "Explorer" })

-- Navigation entre les buffers (onglets du haut)
vim.keymap.set('n', '<S-h>', ':BufferLineCyclePrev<CR>')
vim.keymap.set('n', '<S-l>', ':BufferLineCycleNext<CR>')
vim.keymap.set('n', '<leader>x', ':bdelete<CR>', { desc = "Fermer Buffer" })

-- Navigation entre les splits (Windows)
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- Rester en mode visuel après une indentation
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Fermer le buffer actuel proprement sans fermer le split
vim.keymap.set('n', '<leader>bd', function()
    local bufnr = vim.api.nvim_get_current_buf()
    vim.cmd("bp | sp | bn | bd" .. bufnr) -- Astuce native pour switcher avant de tuer
  end, { desc = "Fermer le buffer" })

