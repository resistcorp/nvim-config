-- return {
--   'nvim-treesitter/nvim-treesitter',
--   lazy = false,
--   build = ":TSUpdate",
--   config = function()
--     local langs = { 'javascript', 'typescript', 'html', 'jsdoc', 'rust', 'svelte', 'lua' }
--     local sitter = require('nvim-treesitter')
--     sitter.setup({
--       -- install_dir = vim.fn.stdpath('data') .. '/site',
--       highlight = { enable = true, additional_vim_regex_highlighting = false },
--       indent = { enable = true},
--       ensure_installed = langs,
--     })
--   end
-- }
return {
  'nvim-treesitter/nvim-treesitter',
  version = false, -- On prend la version la plus récente
  lazy = false,
  build = ":TSUpdate",
  -- event = { "BufReadPost", "BufNewFile" },
  config = function()
    -- On utilise .configs qui est le standard stable
    local configs = require("nvim-treesitter")

    configs.setup({
      ensure_installed = { "svelte", "javascript", "rust", "typescript", "html", "css", "lua", "vim", "vimdoc", "query" },
      sync_install = false,
      auto_install = true,
      highlight = { 
        enable = true, 
        additional_vim_regex_highlighting = false,
      },
      indent = { enable = true },
    })
  end
}
