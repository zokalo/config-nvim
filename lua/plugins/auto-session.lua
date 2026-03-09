-- Auto-save and restore sessions per directory (only inside git repos)
return {
  "rmagatti/auto-session",
  lazy = false,
  opts = {
    auto_save = true,
    auto_restore = true,
    suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
    -- Only create/save sessions when inside a git repo
    auto_create = function()
      local cwd = vim.fn.getcwd()
      local out = vim.fn.systemlist({ "git", "-C", cwd, "rev-parse", "--show-toplevel" })
      return vim.v.shell_error == 0 and #out > 0
    end,
    pre_save_cmds = {
      "NvimTreeClose",
    },
  },
}
