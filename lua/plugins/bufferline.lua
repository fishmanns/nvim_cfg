return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	keys = {
		{ "<leader>1", "<cmd>BufferLineCyclePrev<cr>", desc = "上一个 buffer" },
		{ "<leader>2", "<cmd>BufferLineCycleNext<cr>", desc = "下一个 buffer" },
		{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "固定 buffer" },
		{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "关闭其他" },

		{
			"<leader>3",
			function()
				local buf_type = vim.bo.buftype

				if buf_type == "terminal" then
					vim.cmd("bdelete!")
				else
					vim.cmd("bdelete")
				end
			end,
			{ desc = "关闭当前" },
		},
	},
	opts = {
		options = {
			mode = "buffers", -- 改成 "tabs" 则显示原生 tab
			diagnostics = "nvim_lsp", -- 标签上显示 LSP 错误数
			separator_style = "thin", -- "slant" | "thick" | "thin"
			always_show_bufferline = false, -- 只有一个 buffer 时隐藏
			offsets = { -- 给文件树让位
				{ filetype = "NvimTree", text = "File Explorer", text_align = "left" },
				{ filetype = "neo-tree", text = "Neo-tree", text_align = "left" },
			},
		},
	},
}
