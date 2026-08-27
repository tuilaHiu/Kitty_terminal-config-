return {
  -- import the snacks explorer extra (file tree)
  { import = "lazyvim.plugins.extras.editor.snacks_explorer" },

  -- always show hidden (dotfiles) + ignored files in the explorer AND the file finder
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
          },
          files = {
            hidden = true,
          },
        },
      },
    },
  },
}
