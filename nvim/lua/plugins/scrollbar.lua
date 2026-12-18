-- Scrollbar with diagnostic/search/cursor marks (built-in providers) plus
-- gitsigns hunks.
return {
  "petertriho/nvim-scrollbar",
  event = { "BufReadPost", "BufNewFile" },
  opts = {
    providers = { gitsigns = true },
    -- keyed form adds to the default exclusions instead of replacing them
    exclude = { filetypes = { ["neo-tree"] = true } },
  },
}
