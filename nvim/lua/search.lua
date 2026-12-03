-- Telescope files/grep shared by the <leader>f keys (plugins/telescope.lua) and
-- the dashboard (plugins/snacks.lua). Dotfiles are shown, .git/ and gitignored
-- files are skipped, except that find_files still lists gitignored env files.
local M = {}

local rg_args = { "--hidden", "-g", "!.git" }

---@param kind "find_files"|"live_grep"
---@param opts? table extra picker opts (e.g. cwd)
function M.search(kind, opts)
  opts = vim.deepcopy(opts or {})
  if kind == "find_files" then
    local rg = vim.list_extend({ "rg", "--files", "--color", "never" }, rg_args)
    -- -g overrides .gitignore, so a second pass adds gitignored env files
    local cmd = table.concat(vim.tbl_map(vim.fn.shellescape, rg), " ")
    opts.find_command = {
      "sh",
      "-c",
      ("{ %s; %s -g '.env*' -g '*.env'; } | awk '!seen[$0]++'"):format(cmd, cmd),
    }
  else
    opts.additional_args = rg_args
  end
  require("telescope.builtin")[kind](opts)
end

return M
