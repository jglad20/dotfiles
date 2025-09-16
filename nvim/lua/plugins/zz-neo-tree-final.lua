-- Final Neo-tree configuration with proper icon support
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    lazy = false,
    priority = 500,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle NeoTree" },
      { "<leader>E", "<cmd>Neotree focus<cr>", desc = "Focus NeoTree" },
      { "<space>e", "<cmd>Neotree toggle<cr>", desc = "Toggle NeoTree" },
    },
    config = function()
      -- Make sure icons are loaded
      require("nvim-web-devicons")
      
      -- Custom icon provider for Neo-tree
      local function get_file_icon(filename, extension)
        local icon, hl = require("nvim-web-devicons").get_icon(filename, extension, { default = true })
        return icon or ""
      end
      
      require("neo-tree").setup({
        close_if_last_window = false,
        popup_border_style = "rounded",
        enable_git_status = true,
        enable_diagnostics = true,
        sources = { "filesystem", "buffers", "git_status" },
        open_files_do_not_replace_types = { "terminal", "trouble", "qf" },
        filesystem = {
          bind_to_cwd = false,
          follow_current_file = { enabled = true },
          use_libuv_file_watcher = true,
          filtered_items = {
            visible = false,
            hide_dotfiles = false,
            hide_gitignored = false,
            hide_by_name = {
              ".DS_Store",
              "thumbs.db",
            },
          },
          components = {
            icon = function(config, node, state)
              local highlights = require("neo-tree.ui.highlights")
              local icon = config.default or " "
              local hl = highlights.FILE_ICON
              
              if node.type == "directory" then
                icon = config.folder_closed or ""
                if node:is_expanded() then
                  icon = config.folder_open or ""
                end
                if node.empty_expanded then
                  icon = config.folder_empty or ""
                end
                hl = highlights.DIRECTORY_ICON
              elseif node.type == "file" then
                local filename = node.name
                local extension = filename:match("^.+%.(.+)$")
                local file_icon, file_hl = require("nvim-web-devicons").get_icon(filename, extension, { default = true })
                if file_icon then
                  icon = file_icon
                  hl = file_hl or highlights.FILE_ICON
                end
              end
              
              return {
                text = icon .. " ",
                highlight = hl,
              }
            end,
          },
        },
        window = {
          position = "left",
          width = 40,
          mapping_options = {
            noremap = true,
            nowait = true,
          },
          mappings = {
            ["l"] = "open",
            ["h"] = "close_node",
            ["<cr>"] = "open",
            ["<2-LeftMouse>"] = "open",
            ["<esc>"] = "cancel",
            ["P"] = { "toggle_preview", config = { use_float = true } },
            ["s"] = "open_split",
            ["v"] = "open_vsplit",
            ["t"] = "open_tabnew",
            ["w"] = "open_with_window_picker",
            ["C"] = "close_node",
            ["z"] = "close_all_nodes",
            ["Z"] = "expand_all_nodes",
            ["a"] = {
              "add",
              config = {
                show_path = "none", -- "none", "relative", "absolute"
              },
            },
            ["A"] = "add_directory",
            ["d"] = "delete",
            ["r"] = "rename",
            ["y"] = "copy_to_clipboard",
            ["x"] = "cut_to_clipboard",
            ["p"] = "paste_from_clipboard",
            ["c"] = "copy",
            ["m"] = "move",
            ["q"] = "close_window",
            ["R"] = "refresh",
            ["?"] = "show_help",
            ["<"] = "prev_source",
            [">"] = "next_source",
          },
        },
        default_component_configs = {
          indent = {
            indent_size = 2,
            padding = 1,
            with_markers = true,
            indent_marker = "│",
            last_indent_marker = "└",
            highlight = "NeoTreeIndentMarker",
            with_expanders = true,
            expander_collapsed = "",
            expander_expanded = "",
            expander_highlight = "NeoTreeExpander",
          },
          icon = {
            folder_closed = "",
            folder_open = "",
            folder_empty = "",
            default = "",
            highlight = "NeoTreeFileIcon",
          },
          modified = {
            symbol = "[+]",
            highlight = "NeoTreeModified",
          },
          name = {
            trailing_slash = false,
            use_git_status_colors = true,
            highlight = "NeoTreeFileName",
          },
          git_status = {
            symbols = {
              added = "",
              modified = "",
              deleted = "✖",
              renamed = "󰁕",
              untracked = "",
              ignored = "",
              unstaged = "󰄱",
              staged = "",
              conflict = "",
            },
          },
        },
      })
      
      -- Set highlight groups for file icons
      vim.cmd([[
        highlight NeoTreeFileIcon guifg=#7aa2f7
        highlight NeoTreeDirectoryIcon guifg=#7aa2f7
      ]])
    end,
  },
}