return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				-- python
				null_ls.builtins.formatting.black,
				require("none-ls.diagnostics.ruff"), -- requires none-ls-extras.nvim

				-- cpp
				null_ls.builtins.formatting.clang_format,

				-- lua
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.completion.spell,
				require("none-ls.diagnostics.eslint"), -- requires none-ls-extras.nvim

				-- prettier
				null_ls.builtins.formatting.prettier.with({ filetypes = { "markdown" } }),
				null_ls.builtins.diagnostics.markdownlint,
			},
		})

		vim.keymap.set("n", "<leader>fa", vim.lsp.buf.format, {})
	end,
}
