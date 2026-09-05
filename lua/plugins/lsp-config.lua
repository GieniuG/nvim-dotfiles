return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
    },
    config = function()
        local servers = {
            "lua_ls", "ts_ls", "html", "pyright", "emmet_language_server",
            "cssls", "intelephense", "rust_analyzer", "gopls", "jdtls",
            "taplo", "jsonls", "clangd", "kotlin_language_server",
        }

        require("mason").setup()
        
        require("mason-lspconfig").setup({
            ensure_installed = servers,
        })

        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        for _, server in ipairs(servers) do
            vim.lsp.config(server, {
                capabilities = capabilities,
            })
            vim.lsp.enable(server)
        end

        vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
        vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
    end,
}
