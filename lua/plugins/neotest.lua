return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "rouge8/neotest-rust",
    },
    keys = {
      { "<leader>tt", "<cmd>Neotest summary<cr>", desc = "toggle test window" },
      { "<leader>tr", "<cmd>Neotest run<cr>", desc = "toggle test window" },
      { "<leader>tf", "<cmd>Neotest output<cr>", desc = "toggle test window" },

    },
    config = function()
      require("neotest").setup({
	adapters = {
	  require("neotest-rust")
	}
      })
    end
  },
}
