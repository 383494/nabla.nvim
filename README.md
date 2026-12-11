A fork of [jbyuki/nabla.nvim](https://github.com/jbyuki/nabla.nvim), with typst support and AI slop.

Created mainly for my own use, but PRs are welcome too.

nabla.nvim
-----------

Take your scientific notes in Neovim.

<img src="https://i.postimg.cc/CL9MPM7g/Capture.png" width="400">
<img src="https://user-images.githubusercontent.com/16160544/138817005-d326f3ef-d0b0-4372-9cf3-560fd2ec5dd3.png" width="400">
<img src="https://raw.githubusercontent.com/jbyuki/gifs/main/nabla.png" width="600">

The colorscheme used here is [tokyonight](https://github.com/folke/tokyonight.nvim).

An ASCII math generator from LaTeX and [Typst](https://typst.app/) equations.
Requirements
------------

* Neovim nightly
* A colorscheme which supports treesitter [see here](https://github.com/rockerBOO/awesome-neovim#tree-sitter-supported-colorscheme) _(*)_
* Tree-sitter : [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) _(*)_
  (Not a dependency, but recommended to install parsers).
* **LaTeX**: Latex parser — install with `TSInstall latex` _(*)_
* **Typst** _(optional)_: Typst parser — install with `TSInstall typst` _(*)_
* **oplus**: the rendering core (parsing, layout and ASCII rendering) is provided by the [oplus Lua library](https://github.com/383494/oplus-lua). Pack managers that fetch this repo also fetch oplus; otherwise install it with luarocks or clone it into Neovim's site directory so `require("oplus")` resolves.

_(*): Skip when using LazyVim_

Install
-------

<details>
  <summary>Using <a href="https://github.com/junegunn/vim-plug">vim-plug</a></summary>

  ```vim
  Plug '383494/nabla.nvim'
  Plug '383494/oplus-lua'
  ```

</details>

<details>
  <summary>Using <a href="https://github.com/wbthomason/packer.nvim">packer.nvim</a></summary>

  ```vim
  use '383494/nabla.nvim'
  use '383494/oplus-lua'
  ```

</details>

<details>
  <summary>Using <a href="https://github.com/LazyVim/LazyVim">lazy.vim</a></summary>

  ```lua
    {
        "williamboman/mason.nvim",
        opts = { ensure_installed = { "tree-sitter-cli" } },
    },

    {
        "383494/nabla.nvim",
        dependencies = {
            "383494/oplus-lua",
            "nvim-neo-tree/neo-tree.nvim",
            "williamboman/mason.nvim",
        },
        lazy = true,

        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = { "latex", "typst" },
                auto_install = true,
                sync_install = false,
            })
        end,

        keys = function()
            return {
                {
                    "<leader>p",
                    ':lua require("nabla").popup()<cr>',
                    desc = "NablaPopUp",
                },
            }
        end,
    },
  ```

</details>

<details>
  <summary>Using the built-in package manager</summary>

* Create a folder `pack/<a folder name of your choosing>/start`
* Inside the `start` folder `git clone` both nabla.nvim and its rendering core
  oplus-lua:
  * `git clone https://github.com/383494/nabla.nvim`
  * `git clone https://github.com/383494/oplus-lua`
* In your init.lua, add the pack folder to packpath (see `:help packpath`)

    ```lua
    vim.o.packpath = vim.o.packpath .. ",<path to where pack/ is located>"
    ```

* `git pull` in the plugin folders to update them. You want something more
  viable though, that's why package managers are useful.

</details>

Configuration
-------------

_(Default keymap to nabla-render in LazyVim is `<leader>p`)_

Bind the following command:

```vim
nnoremap <leader>p :lua require("nabla").popup()<CR> " Customize with popup({border = ...})  : `single` (default), `double`, `rounded`
```

See [here](https://github.com/jbyuki/nabla.nvim/issues/35) for virt_lines support.

Usage
-----

* Press <kbd>leader + p</kbd> while the cursor is on a math expression to open floating menu
* Works in `.tex` (LaTeX) and `.typ` (Typst) files

Typst
-----

nabla.nvim supports Typst math syntax in `.typ` files. The detection is automatic
via tree-sitter. Install the Typst parser with `:TSInstall typst`.

Reference
---------

See [test/cases/](test/cases/) for LaTeX examples.
See [test/cases_typst/](test/cases_typst/) for Typst examples.

**Note**: If the notation you need is not present or there is a misaligned expression, feel free to open an [Issue](https://github.com/383494/nabla.nvim/issues).

Credits
-------

* Thanks to jetrosut for his helpful feedback and bug troubleshoot.
* Thanks to nbCloud91 for pointing me to VIM conceals.
* Thanks to clstb for giving suggestions on how to enhance the interaction.
* Thanks to aspeddro for adding preview popups.
* Thanks to Areustle for adding more than 500 new symbols.
* Thanks to kkharji for pointing out virt_lines.
* Thanks to max397574 for a proper treesitter implementation.

Contribute
----------

Consider contributing to upstream and see their [wiki](https://github.com/jbyuki/ntangle.nvim/wiki/How-to-use-ntangle.nvim).

