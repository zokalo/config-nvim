return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",  -- main branch is a rewrite requiring Neovim 0.11+
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "python",
        "c",
        "make",
        "vue",
        "javascript",
        "typescript",
        "bash",
        "dockerfile",
        "yaml",
        "json",
      },
      highlight = { enable = true },
    })
  end,
}
