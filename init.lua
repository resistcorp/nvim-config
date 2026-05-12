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
require('nvim-treesitter').install { 'rust', 'javascript', 'svelte' }
