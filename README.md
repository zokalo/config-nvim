# nvim configuration

Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)
Default config directory (linux/macos): `~/.config/nvim`

## Python development

Completion, syntax/type checking, formatting, and linting are configured via:

- **LSP (Pyright)** – completion, diagnostics, type checking
- **conform.nvim** – black, isort (format on save)
- **nvim-lint** – flake8, mypy

All tools read config from `pyproject.toml` in your project root.

### LSP keymaps

| Key | Action |
|-----|--------|
| `gd` | Goto definition |
| `Ctrl+o` | Go back (after gd) |
| `Ctrl+i` | Go forward |
| `K` | Hover |
| `<leader>rn` | Rename symbol |
| `<leader>e` | Show diagnostic (E (error), W (warning), H (hint) message) |
| `[d` / `]d` | Previous / next diagnostic |

## Buffers ([bufferline.nvim](https://github.com/akinsho/bufferline.nvim))

| Key | Action |
|-----|--------|
| `<leader>bn` | Next buffer |
| `<leader>bp` | Previous buffer |
| `<leader>bd` | Close buffer |
| Click tab | Switch to buffer |

## Completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `Ctrl+Space` | Open completion menu |
| `Enter` | Confirm selection |
| `Ctrl+n` | Next item |
| `Ctrl+p` | Previous item |
| `Ctrl+e` | Abort |

## Extending language support

To extend language support you need to add language in the following files:
- `plugins/treesitter.lua`

## Cheatsheet

- Loading nvim with specified config e.g. `~/.config/my-config`:
  ```sh
  NVIM_APPNAME=my-config nvim
  ```
