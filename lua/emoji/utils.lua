local M = {}

---info notification
---@param msg string
M.info = function(msg)
  vim.notify(msg, vim.log.levels.INFO, { title = "emoji.nvim" })
end

---warning notification
---@param msg string
M.warn = function(msg)
  vim.notify(msg, vim.log.levels.WARN, { title = "emoji.nvim" })
end

---error notification
---@param msg string
M.error = function(msg)
  vim.notify(msg, vim.log.levels.ERROR, { title = "emoji.nvim" })
end

---checks if a module is available
---@param module string
---@return boolean
M.is_module_available = function(module)
  local ok = pcall(require, module)
  if not ok then
    return false
  end
  return true
end

--- Check if the minimum Neovim version is satisfied
--- Expects only the minor version, e.g. "9" for 0.9.1
---@param version number
---@return boolean
M.is_neovim_version_satisfied = function(version)
  local v = vim.version()
  if v.major > 0 then
    return true
  end
  return version <= tonumber(v.minor)
end

---load emoji data from JSON
---@param file_path string
---@return table
M.load_from_json = function(file_path)
  local file, err = io.open(file_path, "r")
  if not file then
    M.error("cannot open data file at '" .. file_path .. "' with error: " .. err)
    return {}
  end

  local content = file:read("a")
  file:close()

  local ok, json_data = pcall(vim.json.decode, content, {})
  if not ok then
    M.error("failed to decode JSON from '" .. file_path .. "': " .. tostring(json_data))
    return {}
  end

  if json_data == nil or type(json_data) ~= "table" or vim.tbl_isempty(json_data) then
    M.error("empty json decoded from '" .. file_path .. "'")
    return {}
  end
  return json_data
end

---creates a list of unique emoji groups
---@param emojis EmojiData
---@return table<string><number>
M.get_groups = function(emojis)
  local groups = {}
  for _, e in ipairs(emojis) do
    groups[e.group] = 1
  end
  return groups
end

---filter emojis based on their group
---@param emojis EmojiData
---@param group string
---@return EmojiData
M.filter_by_group = function(emojis, group)
  ---@type EmojiData
  ---@diagnostic disable-next-line: missing-fields
  local filtered_emojis = {}
  for _, e in ipairs(emojis) do
    if e.group == group then
      table.insert(filtered_emojis, e)
    end
  end
  return filtered_emojis
end

M.insert_string_at_current_cursor = function(text)
  local buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0) --- always returns a tuple
  local row, col = cursor[1], cursor[2]
  row = row - 1 -- Adjust because Lua is 1-indexed but Neovim API expects 0-indexed
  vim.api.nvim_buf_set_text(buf, row, col, row, col, { text })
  -- in insert mode, continue typing after the inserted text
  if vim.api.nvim_get_mode().mode == "i" then
    vim.api.nvim_win_set_cursor(0, { row + 1, col + #text })
  end
end

M.create_emoji_options = function(data)
  local options = {}
  for _, e in ipairs(data) do
    if e.unicodeName ~= nil then
      table.insert(options, {
        insert_text = e.character,
        label = e.character .. " " .. e.unicodeName,
      })
    end
  end
  return options
end

M.create_kaomoji_options = function(data)
  local options = {}
  for _, e in ipairs(data) do
    if e.character ~= nil then
      table.insert(options, {
        insert_text = e.character,
        label = e.character .. " " .. e.group,
      })
    end
  end
  return options
end

-- this file lives at <plugin root>/lua/emoji/utils.lua
local plugin_root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")

local function data_path(relative_path)
  local plugin_path = require("emoji.config").options.plugin_path
  if plugin_path then
    return vim.fs.joinpath(plugin_path, "emoji.nvim", relative_path)
  end
  return vim.fs.joinpath(plugin_root, relative_path)
end

M.get_emoji_data_path = function()
  return data_path(require("emoji.config").paths.emoji)
end

M.get_kaomoji_data_path = function()
  return data_path(require("emoji.config").paths.kaomoji)
end

return M
