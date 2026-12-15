local map = vim.keymap.set

-- vim 快捷键
map("i", "jj", "<Esc>")
map("i", "<C-h>", "<Left>")
map("i", "<C-j>", "<Down>")
map("i", "<C-k>", "<Up>")
map("i", "<C-l>", "<Right>")
map("v", "<leader>y", '"+y', { desc = "复制进入剪贴板" })

-- 水平终端
vim.keymap.set("n", "<leader>th", function()
    vim.cmd("botright 15split | terminal")
end, { desc = "Open horizontal terminal" })

-- 垂直终端
vim.keymap.set("n", "<leader>tv", function()
    vim.cmd("botright vsplit | terminal")
end, { desc = "Open vertical terminal" })

-- 新 Tab 终端
vim.keymap.set("n", "<leader>tt", function()
    vim.cmd("tabnew | terminal")
end, { desc = "Open terminal tab" })

-- 退出终端模式
vim.keymap.set("t", "jj", [[<C-\><C-n>]], {
  desc = "离开终端模式"
})
