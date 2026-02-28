# nvim configuration

Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)
Default config directory (linux/macos): `~/.config/nvim`


## Extending language support

To extend language support you need to add language in the following files:
- `plugins/treesitter.lua`


## cheatsheet

- Loading nvim with specified config e.g. `~/.config/my-config`:
  ```sh
  NVIM_APPNAME=my-config nvim
  ```
