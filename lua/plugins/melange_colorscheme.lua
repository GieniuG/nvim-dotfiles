return {
	"savq/melange-nvim",
	config = function()
		vim.cmd("colorscheme melange")
		vim.cmd("highlight Normal guibg=none")
		vim.cmd([[
          highlight CmpItemAbbrMatch guibg=NONE guifg=#FABD2F
          highlight CmpItemAbbr guibg=NONE guifg=#EBDBB2
          highlight Pmenu guibg=NONE
          highlight NeoTreeNormal guibg=NONE
          highlight NeoTreeTitle guifg=white
          highlight ToggleTerm1Normal guibg=None
        ]])
	end,
}
