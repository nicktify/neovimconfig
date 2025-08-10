return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    opts.options = {
      mode = "tabs",
      show_buffer_close_icons = false,
    }
    return opts
  end,
}
