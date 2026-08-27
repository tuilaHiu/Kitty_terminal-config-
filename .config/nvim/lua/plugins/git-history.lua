return {
  -- Search code in git history (like git log -S)
  -- Answers: "when was this string first introduced / last changed?"
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>gH",
        function()
          Snacks.picker.git_grep()
        end,
        desc = "Git Grep (search history)",
      },
    },
  },
}
