-- 查找并安装 lazy.nvim 
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- 调用 lazy.nvim 读取插件

local plugins = {
  -- 主题
  { "catppuccin/nvim", name="catppuccin", priority=1000},
  -- telecsope
  { 'nvim-telescope/telescope.nvim', tag='0.1.5',
    dependencies={'nvim-lua/plenary.nvim'}
  },
  { 'nvim-treesitter/nvim-treesitter', 
    branch = 'master',
    build = ":TSUpdate"
  },
  { 'ellisonleao/gruvbox.nvim' }
}
local opts = {}

require("lazy").setup(
  plugins,
  opts
)

-- catppuccin
-- require("catppuccin").setup({flavour = 'macchiato'})
-- vim.cmd.colorscheme "catppuccin"

-- telescope 
local builtin = require("telescope.builtin")
vim.keymap.set('n', '<C-p>', builtin.find_files, {}) 
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {}) 

-- treesitter
local ts_config = require("nvim-treesitter.configs")
ts_config.setup({
  ensure_installed = {"lua", "python", "c", "cpp"},
  highlight = {enable = true},
  indent = { enable = true}
})

-- gruvbox
vim.o.background = 'light' -- 或 'light'
vim.cmd.colorscheme('gruvbox')
