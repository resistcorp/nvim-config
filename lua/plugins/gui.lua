local function open_and_refocus(state, command)
  require("neo-tree.sources.filesystem.commands")[command](state)
  vim.schedule(function()
    vim.cmd("Neotree focus")
  end)
end
return {
  -- Barre d'onglets (Buffers)
  {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
   opts = {
      options = {
	custom_filter = function(buf, _)
          -- Directory buffers appears after restoring the session and
          -- they should be ignored.
          local buf_name = vim.api.nvim_buf_get_name(buf)
          local state = vim.uv.fs_stat(buf_name)
          if state and state.type == "directory" then
            return false
          end

          return true
        end,
        mode = "buffers",
       -- separator_style = "slant",
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            text_align = "left",
            separator = true,
          }
        },
      }
    }
  },

  -- Explorateur de fichiers (Sidebar)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      window = {
        width = 30,
	filesystem = {
	  mappings = {
	  },
	  commands = {
	  },
	},
        mappings = {
          -- RACCOURCIS POUR LES SPLITS (depuis l'explorer)
	  --        ["s"] = "open_split",   -- Ouvre en split horizontal
	  --        ["v"] = "open_vsplit",  -- Ouvre en split vertical
	  --        ["t"] = "open_tabnew",  -- Ouvre dans un nouveau Tab
	  ["h"] = "close_node",
	  ["l"] = "open",
	  -- Dans opts.window.mappings de Neo-tree
	  ["<cr>"] = "open",
	  -- 'w' : Pick une fenêtre et y aller (comportement normal)
	  ["w"] = "open_with_window_picker",
	  
	  -- 's' et 'v' : Pick une fenêtre, split, et REVENIR dans neotree
	  ["s"] = function(state) open_and_refocus(state, "split_with_window_picker") end,
	  ["v"] = function(state) open_and_refocus(state, "vsplit_with_window_picker") end,
	},
      },
    }
  }
}
