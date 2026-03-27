-- Fuzzy finder and file browser
return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-file-browser.nvim",
  },
  config = function()
    local telescope = require("telescope")
    local previewers = require("telescope.previewers")

    telescope.setup({
      defaults = {
        file_previewer = previewers.cat.new,
        grep_previewer = previewers.vimgrep.new,
        layout_strategy = "horizontal",
        layout_config = {
          horizontal = {
            preview_width = 0.55,
          },
        },
      },
      extensions = {
        file_browser = {
          theme = "dropdown",
          hijack_netrw = true,
        },
      },
    })
    telescope.load_extension("file_browser")
  end,
}
