return {
  -- Sticky context: current function/class always visible at top while scrolling
  { import = "lazyvim.plugins.extras.ui.treesitter-context" },

  -- Dim inactive code — focus on the scope you're reading
  {
    "folke/snacks.nvim",
    opts = {
      dim = {
        animate = {
          enabled = false,
        },
      },
    },
    keys = {
      {
        "<leader>uD",
        function()
          Snacks.dim()
        end,
        desc = "Toggle Dim (focus scope)",
      },
    },
  },

  -- Smooth scrolling (nicer C-d / C-u)
  {
    "folke/snacks.nvim",
    opts = {
      scroll = {
        animate = {
          duration = { step = 15, total = 100 },
        },
      },
    },
  },
}
