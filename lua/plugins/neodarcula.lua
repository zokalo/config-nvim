return {
  "pmouraguedes/neodarcula.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    transparent = false,
    dim = true,
  },
  config = function(_, opts)
    require("neodarcula").setup(opts)
    vim.cmd.colorscheme("neodarcula")

    -- -- Lighter background (default is #000001, IntelliJ uses #2b2a27)
    vim.api.nvim_set_hl(0, "Normal", { fg = "#DDDDDD", bg = "#292724" })
    vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#DDDDDD", bg = "#292724" })

    -- Dim line numbers
    vim.api.nvim_set_hl(0, "LineNr", { fg = "#5c6370" })
    -- Python type hints in annotations only (str, int, List, etc.) - not class names
    vim.api.nvim_set_hl(0, "pythonType", { fg = "#8888c1" })
    vim.api.nvim_set_hl(0, "@type.annotation", { fg = "#8888c1" })
    -- Python self/cls (144,91,143)
    vim.api.nvim_set_hl(0, "@variable.builtin", { fg = "#905b8f" })
    -- Python dunder methods (__init__, __str__, etc.) - 153,30,161
    vim.api.nvim_set_hl(0, "@function.magic", { fg = "#991ea1" })
    -- Constants (capitalized variables)
    vim.api.nvim_set_hl(0, "@constant", { link = "Variable" })
  end,
}
