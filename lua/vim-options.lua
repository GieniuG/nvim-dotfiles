-- grn to rename a symbol

vim.g.mapleader = " "
--vim.api.nvim_command('highlight Pmenu ctermbg=darkgray')css-

--osc52 for ssh
vim.g.clipboard = 'osc52'

vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set expandtab")
vim.cmd("set shiftwidth=4")

vim.wo.number = true
vim.o.relativenumber = true
-- treesitter highlight safety patch
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  callback = function()
    local ok, parser = pcall(vim.treesitter.get_parser, 0)
    if ok and parser then
      pcall(parser.parse, parser)
    end
  end,
})



-- KEYMAPS:
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set('n', '<ESC>', ':nohlsearch<CR>')
vim.keymap.set('n', '<leader>prev', ':InstantMarkdownPreview<CR>')
vim.keymap.set("n", "T", ':ToggleTerm size=10<CR>')
-- exit terminal mode with ctrl+w
vim.keymap.set("t", "<C-w>", '<C-\\><C-n><C-w>')
--compile
vim.keymap.set("n", "<leader>cp", ":lua require('dap').continue()<CR>")
--ctrl + c to yank
vim.keymap.set('v', '<C-c>', '"+y')
vim.keymap.set('n', '<C-u>', '<C-u>zz')
vim.keymap.set('n', '<C-d>', '<C-d>zz')


-- color config
vim.opt.termguicolors = true
--
--vim.cmd('highlight Comment ctermfg=darkgrey')
--vim.cmd('highlight Constant ctermfg=cyan')
--vim.cmd('highlight Identifier ctermfg=blue')
--vim.cmd('highlight Statement ctermfg=red')
--vim.cmd('highlight PreProc ctermfg=magenta')
--vim.cmd('highlight Type ctermfg=green')
--vim.cmd('highlight Special ctermfg=yellow')
--vim.cmd('highlight LineNr ctermfg=green')



-- Provides example hello world program (you can use any file you want) to make starting new projects easier
-- !!! IT WILL REPLACE THE CURRENT BUFFER !!!
-- you can set a place where your cursor will be after the buffer is replaced by putting {{goto}} in the file
-- the files are in ${config_dir}/lua/sample_files/ and should be named sample.{extension}
function SampleFile()
    local config_path = vim.fn.stdpath("config")
    local path = config_path .. "/lua/sample_files/"
    local ext = vim.fn.expand("%:e")
    if ext ~= "" then ext = "." .. ext end
    local file = io.open(path .. "sample" .. ext, "r")
    if not file then
        vim.print("No file found!")
        return
    end
    local content = {}
    local lineNr = 0
    local curPosition = { 1, 0 }
    while true do
        lineNr = lineNr + 1
        local line = file:read()
        if line == nil then break end
        local i = string.find(line, "{{goto}}")
        if i then
            curPosition = { lineNr, i }
            line = string.gsub(line, "{{goto}}", "")
        end
        table.insert(content, line)
    end
    file:close()
    vim.api.nvim_buf_set_lines(0, 0, -1, false, content)
    vim.api.nvim_win_set_cursor(0, curPosition)
end
vim.api.nvim_set_keymap("n", ":samp", ":lua SampleFile()<CR>", { noremap = true, silent = true })

-- Provides a set of rules based on the file extension to set the editor options, tailored to the programming language
function ExtensionRules()
    local ext = vim.fn.expand("%:e")
    if ext == "" or ext == "txt" then
        vim.cmd("set wrap")
        return
    elseif ext == "cpp" or ext == "c" then
        vim.cmd("set tabstop=2")
        vim.cmd("set softtabstop=2")
        vim.cmd("set expandtab")
        vim.cmd("set shiftwidth=2")
    end

    vim.cmd("set nowrap")
end

ExtensionRules()

vim.api.nvim_create_user_command('Java',function(opts)
    local name = opts.fargs[1]

    os.execute("mkdir "..name)
    os.execute("touch ./"..name.."/Main.java")
    vim.cmd("e "..name.."/Main.java")
    vim.cmd("lua SampleFile()")
end ,{nargs=1})
