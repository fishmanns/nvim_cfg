-- leader 键
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 添加 设置 lua
require("config.settings")

-- 添加 按键映射 lua
require("config.keymaps")

-- 添加 lazy 管理器包
require("config.lazy")

