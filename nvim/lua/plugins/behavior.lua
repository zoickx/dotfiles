return {
  -- don't autoclose all parens
  { "echasnovski/mini.pairs", enabled = false },

  {
    "akinsho/bufferline.nvim",
    keys = {
      { "<leader><tab>h", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
      { "<leader><tab>l", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
    }
  },

  -- {
  --   "neovim/nvim-lspconfig",
  --   opts = {
  --     autoformat = false,
  --   },
  -- },

  -- {
  --   "nvim-telescope/telescope.nvim",
  --   opts = function()
  --
  --     local actions = require("telescope.actions")
  --
  --     return {
  --       mappings = {
  --         i = {
  --           ["<C-j>"] = actions.move_scrolling_down,
  --           ["<C-k>"] = actions.move_selection_previous,
  --         }
  --       }
  --     }
  --   end
  -- }
}
