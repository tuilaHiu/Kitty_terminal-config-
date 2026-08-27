return {
  -- CSV/TSV table view: aligned columns, sticky header, Excel-like navigation
  "hat0uma/csvview.nvim",
  ft = { "csv", "tsv" },
  opts = {
    view = {
      display_mode = "border", -- replace delimiters with a vertical │ border for reading
      spacing = 2,
    },
    -- delimiter auto-detects (comma, tab, semicolon, pipe, colon, space)
  },
  config = function(_, opts)
    require("csvview").setup(opts)
    -- ensure the table view is enabled automatically for csv/tsv files
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "csv", "tsv" },
      callback = function()
        pcall(vim.cmd, "CsvViewEnable")
      end,
    })
  end,
}
