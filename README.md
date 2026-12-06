<h1 align="center">emoji.nvim 😀</h1>

<div align="center">
  <p>
    <img src="https://img.shields.io/badge/NeoVim-%2357A143.svg?&style=for-the-badge&logo=neovim&logoColor=white" alt="Neovim"/>
    <img src="https://img.shields.io/badge/lua-%232C2D72.svg?style=for-the-badge&logo=lua&logoColor=white" alt="Lua"/>
  </p>
</div>
<div align="center">
  <p>
    <img src="https://github.com/Allaman/emoji.nvim/actions/workflows/ci.yml/badge.svg" alt="CI"/>
    <img src="https://img.shields.io/github/repo-size/Allaman/emoji.nvim" alt="size"/>
    <img src="https://img.shields.io/github/issues/Allaman/emoji.nvim.svg" alt="issues"/>
    <img src="https://img.shields.io/github/last-commit/Allaman/emoji.nvim" alt="last commit"/>
    <img src="https://img.shields.io/github/license/Allaman/emoji.nvim" alt="license"/>
    <img src="https://img.shields.io/github/v/release/Allaman/emoji.nvim?sort=semver" alt="release"/>
  </p>
</div>

## ❓ Why

This plugin allows you to easily search and insert emojis and kaomojis in your current buffer.

Though there are a couple of plugins (see [Similar plugins and inspiration](#similar-plugins-and-inspiration)), I decided to make a [15th plugin](https://xkcd.com/927/). 😉

Jokes aside, I could not find a plugin that fulfills my wish for both telescope and cmp integration, so why not write a plugin myself?

## 💫 Features

- No dependencies (relies on `vim.ui.select`).
- (Optional) [fzf-lua](https://github.com/ibhagwan/fzf-lua) integration with `require("fzf-lua").register_ui_select()` (register fzf-lua as the UI for vim.ui.select)
- (Optional) [Snacks Picker](https://github.com/folke/snacks.nvim/blob/main/docs/picker.md) to replace vim.ui.select with snacks you should have pickers enabled `opts = { picker = { enabeld = true }`
- (Optional) [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) integration (emojis only).
- (Optional) [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) integration (emojis only).
- (Optional) [blink.cmp](https://github.com/Saghen/blink.cmp) integration via [blink.compat](https://github.com/saghen/blink.compat) (emojis only).

## 🖼️ Screenshots

<details>
<summary>emojis via vim.ui</summary

[![ui.png](https://s9.gifyu.com/images/SFndT.png)](https://gifyu.com/image/SFndT)

Please note that I use [dressing.nvim](https://github.com/stevearc/dressing.nvim) in this picture so your UI might look different!

</details>

<details>
<summary>kaomojis via vim.ui</summary

[![kaomojis.png](https://s9.gifyu.com/images/SUNSK.png)](https://gifyu.com/image/SUNSK)

Please note that I use [dressing.nvim](https://github.com/stevearc/dressing.nvim) so your UI might look different!

</details>

<details>
<summary>telescope (emojis)</summary

[![telescope.png](https://s9.gifyu.com/images/SFndw.png)](https://gifyu.com/image/SFndw)

</details>

<details>
<summary>cmp (emojis)</summary

[![cmp.png](https://s9.gifyu.com/images/SFnd3.png)](https://gifyu.com/image/SFnd3)

</details>

## 🔧 Installation

Requires Neovim >= 0.10.0.

With [Lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "allaman/emoji.nvim",
  version = "1.0.0", -- optionally pin to a tag
  dependencies = {
    -- optional for nvim-cmp integration
    "hrsh7th/nvim-cmp",
    -- optional for telescope integration
    "nvim-telescope/telescope.nvim",
    -- optional for fzf-lua integration via vim.ui.select
    "ibhagwan/fzf-lua",
  },
  opts = {
    -- default is false, also needed for blink.cmp integration!
    enable_cmp_integration = true,
    -- optional, the plugin finds its own installation directory.
    -- Only set this to load the data from another emoji.nvim checkout
    -- (expects <plugin_path>/emoji.nvim/lua/data/)
    -- plugin_path = vim.fn.expand("$HOME/plugins/"),
  },
  config = function(_, opts)
    require("emoji").setup(opts)
    -- optional for telescope integration
    local ts = require('telescope').load_extension 'emoji'
    vim.keymap.set('n', '<leader>se', ts.emoji, { desc = '[S]earch [E]moji' })
    vim.keymap.set('n', '<leader>sk', ts.kaomoji, { desc = '[S]earch [K]aomoji' })
  end,
}
```

With [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack) (Neovim >= 0.12):

```lua
vim.pack.add({
  -- optionally pin to a version with `version = vim.version.range("6")`
  { src = "https://github.com/allaman/emoji.nvim" },
})

-- only needed to change the defaults, e.g. to enable the nvim-cmp integration
require("emoji").setup({
  enable_cmp_integration = true,
})
```

For nvim-cmp integration add `emoji` to your list of sources:

```lua
local sources = {
  { name = "nvim_lsp" },
  { name = "buffer", keyword_length = 5 },
  { name = "luasnip" },
  { name = "emoji" },
}
```

For telescope integration load the extension via:

```lua
require("telescope").load_extension("emoji")
```

blink.cmp integration:

```lua
{
  "saghen/blink.cmp",
  optional = true,
  dependencies = { "allaman/emoji.nvim", "saghen/blink.compat" },
  opts = {
    sources = {
      default = { "emoji" },
      providers = {
        emoji = {
          name = "emoji",
          module = "blink.compat.source",
          -- overwrite kind of suggestion
          transform_items = function(ctx, items)
            local kind = require("blink.cmp.types").CompletionItemKind.Text
            for i = 1, #items do
              items[i].kind = kind
            end
            return items
          end,
        },
      },
    },
  },
}
```

## 💻 Use

### Emojis

1. `:Emoji` and `:Emoji insert` respective `lua require("emoji").insert()` or `:Emoji by-group` respective `lua require("emoji").insert_by_group()` allows you to select an emoji that is inserted at your cursor's current position.
2. `:Telescope emoji [emoji]` or `Telescope emoji kaomoji` does the same but invokes Telescope instead of `vim.ui.select`. (if telescope.nvim is installed and the extension loaded).
3. While in insert mode typing `:` triggers the autocompletion of nvim-cmp. (if nvim-cmp integration is enabled and configured).

### Kaomojis

1. `:Emoji kaomoji` respective `lua require("emoji").insert_kaomoji()`
2. `:Emoji kaomoji-by-group` respective `lua require("emoji").insert_kaomoji_by_group()`

Autocompletion in command mode is supported.

### Key bindings

emoji.nvim provides `<Plug>` mappings for normal and insert mode:

- `<Plug>(EmojiInsert)`
- `<Plug>(EmojiInsertByGroup)`
- `<Plug>(KaomojiInsert)`
- `<Plug>(KaomojiInsertByGroup)`

```lua
vim.keymap.set({ "n", "i" }, "<C-g>e", "<Plug>(EmojiInsert)")
```

### Health check

Run `:checkhealth emoji` to verify the data files and optional integrations.

### Disable the plugin

Set `vim.g.loaded_emoji = true` before plugins are loaded to prevent emoji.nvim from defining its command and mappings.

## 💡 Similar plugins and inspiration

- [cmp-emoji](https://github.com/hrsh7th/cmp-emoji)
- [nerdy.nvim](https://github.com/2KAbhishek/nerdy.nvim)
- [nerdicons.nvim](https://github.com/nvimdev/nerdicons.nvim)
- [telescope-emoji](https://github.com/xiyaowong/telescope-emoji.nvim)
- [emoji_picker-nvim](https://github.com/WilsonOh/emoji_picker-nvim)
- [telescope-symbols](https://github.com/nvim-telescope/telescope-symbols.nvim)

## ♥️ Credits

Thanks to [hines-r](https://github.com/hines-r) for providing [kaomojis.json](https://github.com/hines-r/kaomoji-api/blob/master/src/kaomoji.json) and [emojibase.dev](https://emojibase.dev/) for providing emoji data.
