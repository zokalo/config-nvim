-- Formatting: black, isort (read [tool.black], [tool.isort] from pyproject.toml)
return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        python = { "isort", "black" },
      },
      format_on_save = {
        lsp_fallback = true,
        timeout_ms = 5000,
      },
    })
  end,
}
