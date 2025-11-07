return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")
		--local mason_path = vim.fn.stdpath("data") .. "/mason/bin/ast-grep"
		null_ls.setup({
			sources = {
				--lua
				null_ls.builtins.formatting.stylua,
				--js
				--null_ls.builtins.diagnostics.quick_lint_js,
				null_ls.builtins.formatting.prettier,
				--python
				--null_ls.builtins.formatting.black,
				null_ls.builtins.formatting.isort,
				--php
				null_ls.builtins.diagnostics.phpcs,
				--java
				null_ls.builtins.formatting.clang_format,
                -- kotlin
                null_ls.builtins.formatting.ktlint,
			},
		})

		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
