return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {"phpactor", "ts_ls", "lua_ls", "html", "cssls", "somesass_ls", "marksman"},
    },
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
}
