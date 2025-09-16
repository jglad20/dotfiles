-- Simple fix for file icons in Neo-tree
return {
  -- Force nvim-web-devicons to load before everything else
  {
    "nvim-tree/nvim-web-devicons",
    lazy = false,
    priority = 1000,
    config = function()
      require("nvim-web-devicons").setup({
        default = true,
      })
    end,
  },
  
  -- Override LazyVim's mini.icons to not be lazy
  {
    "echasnovski/mini.icons",
    lazy = false,
    priority = 999,
    opts = {},
    config = function(_, opts)
      require("mini.icons").setup(opts)
      MiniIcons.mock_nvim_web_devicons()
    end,
  },
}