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

-- Désactiver C-Z
vim.api.nvim_set_keymap('n', '<C-Z>', '<Nop>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<C-Z>', '<Nop>', { noremap = true, silent = true })

-- Remapper C-Z à undo
vim.api.nvim_set_keymap('n', '<C-Z>', 'u', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<C-Z>', '<Esc>u', { noremap = true, silent = true })

-- Remapper C-Q à quitter
vim.api.nvim_set_keymap('n', '<C-Q>', ':qa<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<C-Q>', '<Esc>:qa<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<C-Q>', '<Esc>:qa<CR>', { noremap = true, silent = true })

-- passer directement en visuel avec shift-flèches
-- Mode Insertion : S-up fait esc, v, k
vim.api.nvim_set_keymap('i', '<S-Up>', '<Esc>vk', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<S-Down>', '<Esc>vj', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<S-Left>', '<Esc>vh', { noremap = true, silent = true })
vim.api.nvim_set_keymap('i', '<S-Right>', '<Esc>vl', { noremap = true, silent = true })

-- Mode Normal : S-up fait v, k
vim.api.nvim_set_keymap('n', '<S-Up>', 'vk', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<S-Down>', 'vj', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<S-Left>', 'vh', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<S-Right>', 'vl', { noremap = true, silent = true })

-- Mode Visuel : S-up fait k
vim.api.nvim_set_keymap('v', '<S-Up>', 'k', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<S-Down>', 'j', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<S-Left>', 'h', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', '<S-Right>', 'l', { noremap = true, silent = true })

