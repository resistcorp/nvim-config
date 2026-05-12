return {
  -- Mason reste nécessaire pour télécharger les binaires
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "svelte", "ts_ls", "rust_analyzer" },
    },
  },
  -- Configuration native via nvim-lspconfig (Nouvelle API 0.11+)
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- On utilise la nouvelle API native de Neovim
      -- Plus besoin de require('lspconfig').setup()
      
      vim.lsp.enable('svelte')
      vim.lsp.enable('ts_ls')
      vim.lsp.enable('rust_analyzer')

      -- Raccourcis clavier (API native LspAttach)
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)
        end,
      })
    end,
  },
  -- Autocomplétion (CMP)
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        -- CONFIGURATION MANUELLE UNIQUEMENT
        completion = {
          autocomplete = false, -- Empêche la popup de s'ouvrir toute seule
        },
        mapping = cmp.mapping.preset.insert({
          -- Ctrl+Espace pour forcer l'ouverture
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          ['<Tab>'] = cmp.mapping.select_next_item(),
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'buffer' },
          { name = 'path' },
        })
      })
    end,
  },
}
