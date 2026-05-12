return {
  "folke/flash.nvim",
  event = "VeryLazy",
  opts = {
  },
  keys = {
    -- 1. Le saut classique (Jump)
    { "<leader>s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
    
    -- 2. Sélection Treesitter (le truc magique pour Svelte/Rust)
    { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    
    -- 3. Utiliser Flash pour chercher dans un sens précis (comme f/t)
    { "<leader>r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
  },
}
