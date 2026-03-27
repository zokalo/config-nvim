# nvim configuration

Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)
Default config directory (linux/macos): `~/.config/nvim`

You can find more plugins here: https://neovimcraft.com/
or here: https://github.com/rockerBOO/awesome-neovim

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

## File tree ([nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua))

Shows modified, staged, untracked files with different colors.

| Key | Action |
|-----|--------|
| `<leader>ft` | Toggle file tree |
| `<leader>fc` | Find current file in tree |

## Telescope (fuzzy search)

Telescope uses a terminal-based previewer. Install [bat](https://github.com/sharkdp/bat) for syntax highlighting in previews: `brew install bat`

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search in files) |
| `<leader>fG` | Live grep exact (case-sensitive, whole word) |
| `<leader>fb` | File browser |
| `<leader>fh` | Help tags |
| `<leader>fr` | Recent files |
| `<leader>fs` | Git status (modified, untracked) |
| `Ctrl+q` | Send all results to quickfix list |
| `:copen` | Reopen quickfix list |
| `:cclose` | Close quickfix list |

## Session ([auto-session](https://github.com/rmagatti/auto-session))

Auto-saves and restores open files per directory. Only works inside git repos.

| Key | Action |
|-----|--------|
| `<leader>ws` | Save session |
| `<leader>wr` | Restore session |
| `<leader>wf` | Session picker |
| `<leader>wt` | Toggle autosave |

## Git signs ([gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim))

Shows added, changed, and deleted lines in the sign column.

| Key | Action |
|-----|--------|
| `]h` | Next hunk |
| `[h` | Previous hunk |
| `<leader>hp` | Preview hunk |
| `<leader>hd` | Diff against index |
| `<leader>hr` | Reset hunk |
| `<leader>hb` | Blame line (full commit info) |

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

## Copying and pasting

System clipboard is used by default (`clipboard=unnamedplus` in `options.lua`), so all yank/paste operations work with system copy/paste.

| Key | Action |
|-----|--------|
| `yy` | Copy current line |
| `2yy` | Copy 2 lines |
| `yiw` | Copy word under cursor |
| `y$` | Copy from cursor to end of line |
| `p` | Paste below / after cursor |
| `P` | Paste above / before cursor |

## Moving lines

| Key | Action |
|-----|--------|
| `:m 5` | Move current line to after line 5 |
| `:m 0` | Move current line to top of file |
| `:m $` | Move current line to end of file |
| `:m +1` | Move current line down 1 line (same as `:m+`) |
| `:m -2` | Move current line up 1 line |

In visual mode, select lines first then use `:m` the same way.

## Undo / Redo

| Key | Action |
|-----|--------|
| `u` | Undo |
| `Ctrl+r` | Redo |

## Markdown preview ([markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim))

Opens a live preview in the browser that auto-refreshes as you edit.

| Key | Action |
|-----|--------|
| `:MarkdownPreview` | Open preview in browser |
| `:MarkdownPreviewStop` | Close preview |
| `:MarkdownPreviewToggle` | Toggle preview |

## Extending language support

To extend language support you need to add language in the following files:
- `plugins/treesitter.lua`

## Cheatsheet

- Loading nvim with specified config e.g. `~/.config/my-config`:
  ```sh
  NVIM_APPNAME=my-config nvim
  ```
