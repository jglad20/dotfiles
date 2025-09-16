return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy = false,
    priority = 900,
    opts = {
      override = {},
      default = true,
    },
    config = function(_, opts)
      require("nvim-web-devicons").setup(opts)
    end,
  },
}