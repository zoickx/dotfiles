return {
  { "RRethy/base16-nvim" },

  { "tiagovla/tokyodark.nvim" },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyodark",
    },
  },

  -- no vertical lines for indentation levels
  { "lukas-reineke/indent-blankline.nvim", enabled = false },
  { "echasnovski/mini.indentscope", enabled = false},

  {
    "rcarriga/nvim-notify",
    opts = {
      time_formats = {
        notification = "",
        notification_history = ""
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = {
      sections = {
        lualine_z = { "" },
      },
    }
  },

}
