local M = {}

---@class EmojiConfig
---@field enable_cmp_integration? boolean
---@field plugin_path? string overrides the auto-detected location, expects <plugin_path>/emoji.nvim/lua/data/

---@type EmojiConfig
M.options = {
  enable_cmp_integration = false,
}

M.paths = {
  emoji = "lua/data/emojis.json",
  kaomoji = "lua/data/kaomojis.json",
}

---@param options? EmojiConfig
function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, M.options, options or {})
end

return M
