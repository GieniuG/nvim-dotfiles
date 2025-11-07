return {
	"kylechui/nvim-surround",
	config = function()
        require("nvim-surround").setup{
		keymaps = {
			insert = "<C-g>i",
			insert_line = "<C-g>S",
			normal = "ys",
			normal_cur = "yss",
			normal_line = "YS",
			normal_cur_line = "ySS",
			visual = "S",
			visual_line = "gS",
			delete = "d;",
			change = "c;",
		}
        }
	end,
}
