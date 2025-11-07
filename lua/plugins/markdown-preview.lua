return {
	"instant-markdown/vim-instant-markdown",
    config = function ()
        vim.g.instant_markdown_theme="dark"
        vim.g.instant_markdown_autostart=0
        vim.g.instant_markdown_mathjax = 1
    end
}
