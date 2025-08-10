return {
  "nvim-telescope/telescope.nvim",
  keys = {
    {
      "<leader>fp",
      function()
        require("telescope.builtin").find_files({ cwd = require("lazy.core.config").options.root })
      end,
      desc = "Find Plugin File",
    },
    {
      "<leader>re",
      function()
        require("telescope.builtin").resume()
      end,
      desc = "Resume finder window",
    },
    {
      "<leader>sf",
      function()
        require("telescope.builtin").find_files(require("telescope.themes").get_dropdown({
          previewer = false,
          layout_config = {
            height = 0.4,
            width = 0.6,
          },
          no_ignore = true,
          hidden = true,
          find_command = {
            "rg",
            "-uu",
            "--files",
            "--hidden",
            "-g",
            "!.git/",
            "-g",
            "!node_modules",
            "-g",
            "!tmp/",
            "-g",
            "!build/",
            "-g",
            "!dist/",
            "-g",
            "!.sst/",
          },
        }))
      end,
      desc = "Search files (custom)",
    },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { prompt_position = "top" },
      sorting_strategy = "ascending",
      winblend = 0,
    },
  },
}
