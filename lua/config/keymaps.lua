local map = vim.keymap.set

-- vim 快捷键
map("i", "jj", "<Esc>")
map("i", "<C-h>", "<Left>")
map("i", "<C-j>", "<Down>")
map("i", "<C-k>", "<Up>")
map("i", "<C-l>", "<Right>")
map("v", "<leader>y", '"+y', { desc = "复制进入剪贴板" })
