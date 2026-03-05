-- Buffer line (tab bar for open files)
return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    options = {
      mode = "buffers",
      themable = true,
      numbers = "none",
      close_command = "bdelete! %d",
      right_mouse_command = "bdelete! %d",
      left_mouse_command = "buffer %d",
      middle_mouse_command = nil,
      indicator = { style = "icon", icon = "▎" },
      buffer_close_icon = "󰅖",
      modified_icon = "●",
      close_icon = "󰅖",
      left_trunc_marker = "󰂰",
      right_trunc_marker = "󰂱",
      max_name_length = 18,
      max_prefix_length = 15,
      truncate_names = true,
      tab_size = 18,
      diagnostics = "nvim_lsp",
      diagnostics_update_in_insert = false,
      offsets = {
        {
          filetype = "NvimTree",
          text = function()
            return vim.fn.fnamemodify(vim.fn.getcwd(), ":t") or "Explorer"
          end,
          text_align = "left",
          separator = true,
        },
      },
    },
  },
}
