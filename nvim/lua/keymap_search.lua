-- Normal-mode palette: real keymaps, built-in keys and Ex commands. Built-ins
-- aren't mappings, so `:Telescope keymaps` can't see them. Their descriptions
-- come from which-key (readable, ~100 keys) and then Neovim's own index.txt
-- (terse, everything else). which-key empties its preset tables once it
-- parses them, so its descriptions are read from its parsed list.
local M = {}

local index_cache

-- index.txt rows look like `|CTRL-W_-|	CTRL-W -	   decrease current window height N lines`
local function read_index()
  if index_cache then
    return index_cache
  end
  local keys, cmds = {}, {}
  local section
  for line in io.lines(vim.fs.joinpath(vim.env.VIMRUNTIME, "doc", "index.txt")) do
    if line:find("*normal-index*", 1, true) then
      section = "normal"
    elseif line:find("*visual-index*", 1, true) then
      section = nil
    elseif line:find("*ex-cmd-index*", 1, true) then
      section = "ex"
    elseif section == "normal" then
      local tag, text, desc = line:match("^|([^|]+)|%s+([^\t]+)\t+%s*[%d,]*%s*(.-)%s*$")
      -- v_/o_ rows are text objects and operator-pending keys, not commands
      if tag and not tag:find("^[vo]_") and not text:find("Mouse") then
        local display = text
          :gsub("CTRL%-<([^>]+)>", "<C-%1>")
          :gsub("CTRL%-(.)", "<C-%1>")
          :gsub(" ", "")
          :gsub('^%["x%]', "")
        local feed = display:gsub("{.*$", "")
        if feed ~= "" then
          keys[#keys + 1] = { lhs = display, keys = feed, desc = desc }
        end
      end
    elseif section == "ex" then
      local name, desc = line:match("^|:([^|]+)|%s+:%S*%s+(.-)%s*$")
      if name and name ~= "range" then
        cmds[#cmds + 1] = { name = name, desc = desc }
      end
    end
  end
  index_cache = { keys = keys, cmds = cmds }
  return index_cache
end

local function collect()
  local items, seen = {}, {}
  local function add_key(lhs, desc, display)
    local key = vim.fn.keytrans(vim.keycode(lhs))
    if not seen[key] and desc and desc ~= "" then
      seen[key] = true
      items[#items + 1] = { lhs = display or key, keys = key, desc = desc }
    end
  end
  local function add_cmd(name, desc)
    if not seen[":" .. name] then
      seen[":" .. name] = true
      items[#items + 1] = { lhs = ":" .. name, cmd = name, desc = desc or "" }
    end
  end

  for _, map in ipairs(vim.api.nvim_buf_get_keymap(0, "n")) do
    add_key(map.lhs, map.desc)
  end
  for _, map in ipairs(vim.api.nvim_get_keymap("n")) do
    if not map.lhs:find("<Plug>") then
      add_key(map.lhs, map.desc)
    end
  end
  for _, map in ipairs(require("which-key.config").mappings) do
    if map.preset and map.mode == "n" then
      add_key(map.lhs, map.desc)
    end
  end
  local index = read_index()
  for _, key in ipairs(index.keys) do
    add_key(key.keys, key.desc, key.lhs)
  end
  for name, cmd in pairs(vim.api.nvim_get_commands({})) do
    add_cmd(name, cmd.definition)
  end
  for _, cmd in ipairs(index.cmds) do
    add_cmd(cmd.name, cmd.desc)
  end
  return items
end

function M.open()
  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")
  local action_state = require("telescope.actions.state")

  pickers
    .new({}, {
      prompt_title = "Keymaps & Commands",
      finder = finders.new_table({
        results = collect(),
        entry_maker = function(item)
          return {
            value = item,
            display = ("%-16s %s"):format(item.lhs, item.desc),
            ordinal = item.lhs .. " " .. item.desc,
          }
        end,
      }),
      sorter = conf.generic_sorter({}),
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          local entry = action_state.get_selected_entry()
          actions.close(prompt_bufnr)
          if not entry then
            return
          end
          if entry.value.cmd then
            -- left on the command line so arguments can be added before <CR>
            vim.api.nvim_feedkeys(":" .. entry.value.cmd .. " ", "n", true)
          else
            vim.api.nvim_feedkeys(vim.keycode(entry.value.keys), "t", true)
          end
        end)
        return true
      end,
    })
    :find()
end

return M
