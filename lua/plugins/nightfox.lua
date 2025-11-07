return { {
    "EdenEast/nightfox.nvim",
    config = function()
        local palettes = {
            all = {
                bg1="#000000"
            },
        }
        require("nightfox").setup({ palettes = palettes })
    end
} }
