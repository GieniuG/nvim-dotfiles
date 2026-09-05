return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	branch = "main",
	config = function()
		-- 1. Install parsers directly via the new API
		require("nvim-treesitter").install({
			"c",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"markdown",
			"markdown_inline",
			"kotlin",
            "javascript",
		})

		-- 2. Enable highlighting natively
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local max_filesize = 100 * 1024 -- 100 KB
				local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(args.buf))

				-- Disable treesitter for large files
				if ok and stats and stats.size > max_filesize then
					return
				end

				-- Start treesitter natively
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
