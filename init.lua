require("config.options")
require("config.keys")
require("config.lazy")

-- for some reason, svelte buffers don't get highlighted 🤔
vim.api.nvim_create_autocmd({ "FileType" }, {
  pattern = "svelte",
  callback = function()
    local ok, err = pcall(vim.treesitter.start)
    if not ok then
      print("Erreur TS Svelte: " .. err)
    end
  end,
})
vim.api.nvim_create_autocmd({ "FileType" }, {
  pattern = "js",
  callback = function()
    local ok, err = pcall(vim.treesitter.start)
    if not ok then
      print("Erreur TS js: " .. err)
    end
    ok, err = pcall(vim.lsp.config('js'))
    if not ok then
      print("Erreur TS js: " .. err)
    end
 end,
})

require('nvim-treesitter').install { 'rust', 'javascript', 'svelte' }
