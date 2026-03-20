-- Fuzzy finder and file browser
return {
  "nvim-telescope/telescope.nvim",
  tag = "v0.2.1",  -- pin to stable; master can hit "Invalid buffer id" in buffer_previewer
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-file-browser.nvim",
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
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
