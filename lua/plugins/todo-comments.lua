-- Highlight TODO, FIXME, NOTE and other comment tags
return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    keywords = {
      TODO = { icon = " ", color = "warning" },
    },
    colors = {
      warning = { "#ffff00" },
    },
  },
}
