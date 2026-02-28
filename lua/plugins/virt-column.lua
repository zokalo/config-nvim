-- Ruler lines (https://github.com/xiyaowong/virtcolumn.nvim)
-- (supports different colors for different line widths)
return {
  "lukas-reineke/virt-column.nvim",
  config = function()
    require("virt-column").setup({
      virtcolumn = "80,100,120",
      char = "▕",
    })
  end,
}
