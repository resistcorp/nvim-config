return {
  {
  "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true, -- C'est l'option officielle
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function(_, opts)
      require("tokyonight").setup({
	  style = "night",
	  transparent = true,
      })
      vim.cmd("colorscheme tokyonight")
    end
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      theme = "tokyonight",
    }
  },
  { 'nvim-mini/mini.icons', version = false },
}
