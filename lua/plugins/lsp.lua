-- LSP: completion, syntax errors, type checking
-- Pyright reads [tool.pyright] from pyproject.toml
return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "williamboman/mason.nvim",  -- external tools manager (those which runs in separate processes)
    "williamboman/mason-lspconfig.nvim",  -- bridges mason.nvim with the lspconfig plugin
    "WhoIsSethDaniel/mason-tool-installer.nvim",  -- automatically install tools for LSP servers, linters, formatters, etc.
    "hrsh7th/cmp-nvim-lsp",  -- completion from LSP
  },
  config = function()
    require("mason").setup()
    require("mason-tool-installer").setup({
      ensure_installed = {
        "pyright",
        "black",
        "isort",
        "flake8",
        "mypy",
      },
    })
    -- Highlight diagnostics in code (underline + virtual text)
    vim.diagnostic.config({
      underline = true,
      virtual_text = { prefix = "› ", spacing = 4 },
      severity_sort = true,
    })

    -- Capabilities for all LSP servers (needed for nvim-cmp)
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    -- Keymaps when LSP attaches
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(ev)
        local opts = { buffer = ev.buf, desc = "LSP" }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      end,
    })

    require("mason-lspconfig").setup({
      ensure_installed = { "pyright" },
      automatic_enable = true,
    })
  end,
}
