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

-- vim 快捷键
vim.cmd("inoremap jj <Esc>")
vim.cmd("inoremap <C-h> <Left>")
vim.cmd("inoremap <C-j> <Down>")
vim.cmd("inoremap <C-k> <Up>")
vim.cmd("inoremap <C-l> <Right>")

-- 添加 lazy 管理器包
require("config.lazy")
