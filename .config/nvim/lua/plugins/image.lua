return {
  {
    "3rd/image.nvim",
    event = "VeryLazy",
    opts = {
      backend = "kitty",
      processor = "magick_cli",

      max_width_window_percentage = 95,
      max_height_window_percentage = 95,

      window_overlap_clear_enabled = true,

      hijack_file_patterns = {
        "*.png",
        "*.jpg",
        "*.jpeg",
        "*.gif",
        "*.webp",
      },
    },
  },
}
