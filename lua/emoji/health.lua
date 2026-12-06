local M = {}

local function check_data_file(name, path)
  if vim.fn.filereadable(path) == 0 then
    vim.health.error(name .. " data file not found: " .. path, "Remove `plugin_path` from your config or fix its value")
    return
  end
  local ok, data = pcall(vim.json.decode, table.concat(vim.fn.readfile(path), "\n"))
  if not ok or type(data) ~= "table" or vim.tbl_isempty(data) then
    vim.health.error(name .. " data file is invalid: " .. path)
    return
  end
  vim.health.ok(name .. " data file: " .. path)
end

M.check = function()
  local utils = require("emoji.utils")
  local config = require("emoji.config")

  vim.health.start("emoji.nvim")

  if utils.is_neovim_version_satisfied(10) then
    vim.health.ok("Neovim >= 0.10.0")
  else
    vim.health.error("Neovim >= 0.10.0 is required")
  end

  check_data_file("Emoji", utils.get_emoji_data_path())
  check_data_file("Kaomoji", utils.get_kaomoji_data_path())

  if not config.options.enable_cmp_integration then
    vim.health.info("nvim-cmp integration disabled")
  elseif utils.is_module_available("cmp") then
    vim.health.ok("nvim-cmp integration enabled and nvim-cmp found")
  else
    vim.health.error("nvim-cmp integration enabled but nvim-cmp not found", "Install nvim-cmp or blink.compat")
  end

  if utils.is_module_available("telescope") then
    vim.health.ok("telescope.nvim found (optional)")
  else
    vim.health.info("telescope.nvim not found (optional)")
  end
end

return M
