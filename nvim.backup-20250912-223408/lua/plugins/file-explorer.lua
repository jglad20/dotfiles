-- Back to Neo-tree with the LazyVim default setup
return {
  -- Remove oil
  { "stevearc/oil.nvim", enabled = false },
  
  -- Just enable the LazyVim Neo-tree extra properly
  {
    "LazyVim/LazyVim",
    opts = {
      icons = {
        enabled = true,
      },
    },
  },
}