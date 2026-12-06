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
  local merged = vim.tbl_deep_extend("force", {}, M.options, options or {})
  vim.validate({
    enable_cmp_integration = { merged.enable_cmp_integration, "boolean" },
    plugin_path = { merged.plugin_path, "string", true },
  })
  M.options = merged
end

return M
