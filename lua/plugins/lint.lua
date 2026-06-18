-- Linting: flake8, mypy (read pyproject.toml)
return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("lint").linters_by_ft = {
      python = { "flake8", "mypy" },
    }

    -- flake8 reads stdin and resolves pyproject.toml from os.getcwd(), so pin
    -- the lint cwd to the nearest ancestor that actually declares flake8 config
    -- (skip nested pyproject.toml files without [tool.flake8]).
    local function declares_flake8(path)
      local fd = io.open(path, "r")
      if not fd then return false end
      local content = fd:read("*a")
      fd:close()
      local pattern = vim.fs.basename(path) == "pyproject.toml" and "%[tool%.flake8%]" or "%[flake8%]"
      return content:match(pattern) ~= nil
    end

    local function project_root()
      local bufpath = vim.api.nvim_buf_get_name(0)
      if bufpath == "" then return nil end
      local matches = vim.fs.find(
        { "pyproject.toml", "setup.cfg", ".flake8" },
        { upward = true, path = vim.fs.dirname(bufpath), limit = math.huge }
      )
      for _, path in ipairs(matches) do
        if declares_flake8(path) then
          return vim.fs.dirname(path)
        end
      end
      return nil
    end

    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      callback = function()
        require("lint").try_lint(nil, { cwd = project_root() })
      end,
    })
  end,
}
