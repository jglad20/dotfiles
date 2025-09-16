-- Simple AI completion setup using CodeCompanion
-- Save this as ~/.config/nvim/lua/plugins/ai-completion.lua

return {
  -- CodeCompanion.nvim for Claude chat and assistance
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope.nvim", -- Optional for action palette
    },
    config = function()
      require("codecompanion").setup({
        strategies = {
          chat = {
            adapter = "anthropic",
          },
          inline = {
            adapter = "anthropic",
          },
        },
        adapters = {
          anthropic = function()
            return require("codecompanion.adapters").extend("anthropic", {
              env = {
                api_key = "ANTHROPIC_API_KEY",
              },
              schema = {
                model = {
                  default = "claude-3-5-sonnet-20241022",
                },
              },
            })
          end,
        },
        display = {
          action_palette = {
            provider = "telescope", -- Optional: you can set to "select" if you don't have telescope
          },
        },
        opts = {
          log_level = "ERROR",
        },
      })
      
      -- Keybindings
      vim.api.nvim_set_keymap("n", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("v", "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("n", "<leader>ca", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("v", "<leader>ca", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
      
      -- Inline completion-like features
      vim.api.nvim_set_keymap("n", "<leader>ce", "<cmd>CodeCompanion /explain<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("v", "<leader>ce", "<cmd>CodeCompanion /explain<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("n", "<leader>cf", "<cmd>CodeCompanion /fix<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("v", "<leader>cf", "<cmd>CodeCompanion /fix<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("n", "<leader>co", "<cmd>CodeCompanion /optimize<cr>", { noremap = true, silent = true })
      vim.api.nvim_set_keymap("v", "<leader>co", "<cmd>CodeCompanion /optimize<cr>", { noremap = true, silent = true })
      
      vim.notify("CodeCompanion loaded. Use <leader>cc for chat, <leader>ca for actions", vim.log.levels.INFO)
    end,
  },
}