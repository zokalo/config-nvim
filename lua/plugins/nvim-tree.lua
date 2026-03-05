-- File tree browser with git status colors
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    -- Custom Git decorator: A for staged new files (added), M for modified (staged/unstaged)
    -- Must be inside config so nvim-tree is loaded first
    local GitDecorator = require("nvim-tree.renderer.decorator.git")
    local GitDecoratorA = GitDecorator:extend()

    function GitDecoratorA:build_icons_by_status(glyphs)
      GitDecorator.build_icons_by_status(self, glyphs)
      local added_str = (glyphs.added and #glyphs.added > 0) and glyphs.added or "A"
      self.icons_by_status.added = {
        str = added_str,
        hl = { "NvimTreeGitStagedIcon" },
        ord = 0.5,
      }
    end

    function GitDecoratorA:build_icons_by_xy(icons)
      GitDecorator.build_icons_by_xy(self, icons)
      self.icons_by_xy["A "] = { icons.added }
      self.icons_by_xy["AD"] = { icons.added }
    end

    -- Replace built-in Git decorator so builder passes { explorer } (builtins get args, custom don't)
    package.loaded["nvim-tree.renderer.decorator.git"] = nil
    package.loaded["nvim-tree.renderer.decorator.git"] = GitDecoratorA

    -- Whitish instead of default cyan for folders
    vim.api.nvim_set_hl(0, "NvimTreeFolderName", { fg = "#e0e0e0" })
    vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { fg = "#e0e0e0" })
    vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName", { fg = "#e0e0e0" })

    -- Git status colors (files)
    vim.api.nvim_set_hl(0, "NvimTreeGitFileIgnoredHL", { fg = "#968578" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileStagedHL", { fg = "#50a255" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileDirtyHL", { fg = "#79e46f" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileNewHL", { fg = "#bb5959" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileRenamedHL", { fg = "#50a255" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileDeletedHL", { fg = "#c12222" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFileMergeHL", { fg = "#c12222" })
    -- Same colors for folders
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderIgnoredHL", { fg = "#968578" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderStagedHL", { fg = "#50a255" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderDirtyHL", { fg = "#79e46f" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderNewHL", { fg = "#bb5959" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderRenamedHL", { fg = "#50a255" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderDeletedHL", { fg = "#c12222" })
    vim.api.nvim_set_hl(0, "NvimTreeGitFolderMergeHL", { fg = "#c12222" })

    require("nvim-tree").setup({
      git = {
        enable = true,
        ignore = false,
      },
      filters = {
        git_ignored = false,
      },
      view = {
        width = 35,
        side = "left",
      },
      renderer = {
        root_folder_label = false,  -- hide current directory from header (shown in bufferline offset)
        special_files = {},  -- exclude special color for README.md & etc (was colored via NvimTreeSpecialFile→Title)
        decorators = {
          "Git",
          "Open",
          "Hidden",
          "Modified",
          "Bookmark",
          "Diagnostics",
          "Copied",
          "Cut",
        },
        highlight_git = "all",
        indent_markers = {
          enable = true,
          icons = { corner = "└", edge = "│", item = "│", none = " " },
        },
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
          web_devicons = {
            file = { enable = true, color = true },
            folder = { enable = true, color = true },
          },
          git_placement = "right_align",
          glyphs = {
            git = {
              ignored = "!",
              untracked = "?",
              staged = "M",
              unstaged = "M",
              renamed = "R",
              unmerged = "",
              deleted = "D",
            },
          },
        },
      },
    })
  end,
}
