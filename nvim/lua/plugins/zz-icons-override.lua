-- Force nvim-web-devicons over mini.icons for file icons
return {
  -- Disable mini.icons completely
  {
    "echasnovski/mini.icons",
    enabled = false,
  },
  -- Ensure nvim-web-devicons is used
  {
    "nvim-tree/nvim-web-devicons",
    lazy = false,
    priority = 1000,
    config = function()
      require("nvim-web-devicons").setup({
        override = {
          -- Add specific file type icons if needed
          lua = {
            icon = "",
            color = "#51a0cf",
            name = "Lua",
          },
          md = {
            icon = "",
            color = "#519aba",
            name = "Markdown",
          },
          json = {
            icon = "",
            color = "#cbcb41",
            name = "Json",
          },
          js = {
            icon = "",
            color = "#f1e05a",
            name = "JavaScript",
          },
          ts = {
            icon = "",
            color = "#2b7489",
            name = "TypeScript",
          },
          py = {
            icon = "",
            color = "#3776ab",
            name = "Python",
          },
          go = {
            icon = "",
            color = "#00add8",
            name = "Go",
          },
          rs = {
            icon = "",
            color = "#dea584",
            name = "Rust",
          },
          toml = {
            icon = "",
            color = "#9c4221",
            name = "Toml",
          },
          yaml = {
            icon = "",
            color = "#6d8086",
            name = "Yaml",
          },
          yml = {
            icon = "",
            color = "#6d8086",
            name = "Yml",
          },
          sh = {
            icon = "",
            color = "#4d5a5e",
            name = "Shell",
          },
          zsh = {
            icon = "",
            color = "#4d5a5e",
            name = "Zsh",
          },
          bash = {
            icon = "",
            color = "#4d5a5e",
            name = "Bash",
          },
          vim = {
            icon = "",
            color = "#019733",
            name = "Vim",
          },
          dockerfile = {
            icon = "",
            color = "#2496ed",
            name = "Dockerfile",
          },
          Dockerfile = {
            icon = "",
            color = "#2496ed",
            name = "Dockerfile",
          },
          ["docker-compose.yml"] = {
            icon = "",
            color = "#2496ed",
            name = "DockerCompose",
          },
          ["docker-compose.yaml"] = {
            icon = "",
            color = "#2496ed",
            name = "DockerCompose",
          },
          html = {
            icon = "",
            color = "#e34c26",
            name = "Html",
          },
          css = {
            icon = "",
            color = "#563d7c",
            name = "Css",
          },
          scss = {
            icon = "",
            color = "#c6538c",
            name = "Scss",
          },
          sass = {
            icon = "",
            color = "#a53b70",
            name = "Sass",
          },
          less = {
            icon = "",
            color = "#1d365d",
            name = "Less",
          },
          txt = {
            icon = "",
            color = "#89e051",
            name = "Text",
          },
          lock = {
            icon = "",
            color = "#ffbb01",
            name = "Lock",
          },
          zip = {
            icon = "",
            color = "#eca517",
            name = "Zip",
          },
          tar = {
            icon = "",
            color = "#eca517",
            name = "Tar",
          },
          gz = {
            icon = "",
            color = "#eca517",
            name = "Gzip",
          },
          ["package.json"] = {
            icon = "",
            color = "#e8274b",
            name = "PackageJson",
          },
          ["package-lock.json"] = {
            icon = "",
            color = "#7a0d21",
            name = "PackageLockJson",
          },
        },
        color_icons = true,
        default = true,
        strict = true,
      })
      
      -- Set global variable to ensure compatibility
      vim.g.have_nerd_font = true
      
      -- Create a mock for mini.icons compatibility
      _G.MiniIcons = {
        get = function(category, name)
          if category == "file" or category == "extension" then
            local icon, color = require("nvim-web-devicons").get_icon(name)
            return icon or "", color or "#6d8086"
          elseif category == "directory" then
            return "", "#7aa2f7"
          else
            return "", "#6d8086"
          end
        end,
        mock_nvim_web_devicons = function()
          -- Already using nvim-web-devicons
        end,
      }
    end,
  },
}