-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- use `vim.keymap.set` instead
local map = vim.keymap.set

--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
-- vim.g.mapleader = " "
-- vim.g.maplocalleader = " "

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Remap for dealing with word wrap
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Go to definition open on new tab
map("n", "gn", "<cmd>tab split | lua vim.lsp.buf.definition()<CR>", {})
map("n", "gs", "<cmd>vs | lua vim.lsp.buf.definition()<CR>", {})

-- vim.keymap.set('n', '<leader>?', require('telescope.builtin').oldfiles, { desc = '[?] Find recently opened files' })
map("n", "<leader>?", function()
  require("telescope.builtin").oldfiles(require("telescope.themes").get_dropdown({
    -- winblend = 10,
    -- previewer = false,
    layout_config = {
      height = 0.4,
      width = 0.6,
    },
  }))
end, { desc = "[ ] Find existing buffers" })

map("n", "<leader><space>", function()
  require("telescope.builtin").buffers(require("telescope.themes").get_dropdown({
    -- winblend = 10,
    -- previewer = false,
    layout_config = {
      height = 0.4,
      width = 0.6,
    },
  }))
end, { desc = "[ ] Find existing buffers" })

map("n", "<leader>/", function()
  -- You can pass additional configuration to telescope to change theme, layout, etc.
  require("telescope.builtin").current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
    -- winblend = 10,
    -- previewer = false,
    layout_config = {
      height = 0.4,
      width = 0.6,
    },
  }))
end, { desc = "[/] Fuzzily search in current buffer]" })

-- vim.keymap.set('n', '<leader>sg', require('telescope.builtin').live_grep, { desc = '[S]earch [G]rep' })
map("n", "<leader>sg", function()
  require("telescope.builtin").live_grep(require("telescope.themes").get_dropdown({
    layout_config = {
      height = 0.4,
      width = 0.6,
    },
  }))
end, { desc = "[/] Fuzzily search in current buffer]" })

-- resume function
map("n", "<leader>re", require("telescope.builtin").resume, { desc = "[S]earch [G]rep" })

map("n", "<leader>sf", function()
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
    },
  }))
end, { desc = "[S]earch [F]iles" })

-- map("n", "<leader>sw", function()
--   require("telescope.builtin").grep_string(require("telescope.themes").get_dropdown({
--     previewer = true,
--     layout_config = {
--       height = 0.4,
--       width = 0.6,
--     },
--     find_command = {
--       "rg",
--       "-uu",
--       "--files",
--       "--hidden",
--       "-g",
--       "!.git/",
--       "-g",
--       "!node_modules",
--       "-g",
--       "!tmp/",
--       "-g",
--       "!build/",
--       "-g",
--       "!dist/",
--     },
--   }))
-- end, { desc = "[S]earch current [W]ord" })

map("n", "<leader>sh", require("telescope.builtin").help_tags, { desc = "[S]earch [H]elp" })
map("n", "<leader>sd", require("telescope.builtin").diagnostics, { desc = "[S]earch [D]iagnostics" })

-- Diagnostic keymaps
-- vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
-- vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
map("n", "<leader>e", vim.diagnostic.open_float)
map("n", "<leader>q", vim.diagnostic.setloclist)

-- configure junp 10 lines up and down
-- map("n", "K", "5k", { noremap = true, silent = true })
-- map("n", "J", "5j", { noremap = true, silent = true })

map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- copy from  https://github.com/craftzdog/dotfiles-public/blob/master/.config/nvim/lua/config/keymaps.lua
map("n", "<space>p", '"0p')
map("n", "<space>P", '"0P')
map("v", "<space>p", '"0p')
map("n", "<space>c", '"_c')
map("n", "<space>C", '"_C')
map("v", "<space>c", '"_c')
map("v", "<space>C", '"_C')
map("n", "<space>d", '"_d')
map("n", "<space>D", '"_D')
map("v", "<space>d", '"_d')
map("v", "<space>D", '"_D')

map("n", "<leader>lg", ":LazyGit<CR>", { noremap = true, silent = true })

-- map("n",    "<Tab>",         ">>",  { noremap = true, silent = true })
-- map("n",    "<S-Tab>",       "<<",  { noremap = true, silent = true })
-- map("v",    "<Tab>",         ">gv", { noremap = true, silent = true })
-- map("v",    "<S-Tab>",       "<gv", { noremap = true, silent = true })
