local map = vim.keymap.set

-- Go to definition open on new tab
map("n", "gn", "<cmd>tab split | lua vim.lsp.buf.definition()<CR>", {})
-- Go to definition open a vertical tab
map("n", "gs", "<cmd>vs | lua vim.lsp.buf.definition()<CR>", {})

map("n", "-", "<CMD>Oil<CR>", { desc = "Oil" })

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

map("n", "<leader>lg", ":LazyGit<CR>")
