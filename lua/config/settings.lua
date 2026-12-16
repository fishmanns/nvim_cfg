-- 按 tab 插入空格而不是 tab 字符
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
-- 插入模式下 tab 按 2 列处理
vim.cmd("set softtabstop=2")
-- >> 和 << 按 2 列处理
vim.cmd("set shiftwidth=2")

-- 行号
vim.cmd("set number")
vim.cmd("set relativenumber")

-- 语法显示
vim.cmd("syntax on")

-- 鼠标
vim.cmd("set mouse=a")

-- 高亮当前行号
vim.opt.cursorline = true

-- error 渲染
vim.opt.updatetime = 250

--vim.api.nvim_create_autocmd("CursorHold", {
--	callback = function()
--		vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
--	end,
--})

vim.keymap.set("n", "<leader>e", function()
	vim.diagnostic.open_float(nil, { focus = true, focusable = true, scope = "cursor" })
end, { desc = "查看诊断（再按一次进入）" })
