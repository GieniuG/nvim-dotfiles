return {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependecies = {
        "mfussenegger/nvim-dap",
    },
    config = function (_,opts)
        -- local path="/home/gieniu/.local/share/nvim/mason/packages/debugpy/venv/bin/python"
        require("dap-python").setup("python3")
    end
}
