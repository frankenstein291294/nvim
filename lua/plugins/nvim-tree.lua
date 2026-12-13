return {
    'nvim-tree/nvim-tree.lua',
    dependencies = {
        'nvim-tree/nvim-web-devicons', -- optional
    },
    config = function ()
        require('nvim-tree').setup({
            view = {
                width = 40
            },
            on_attach = function(bufnr)
                local api = require("nvim-tree.api")

                -- Carga los mapeos por defecto de nvim-tree (recomendado)
                api.map.on_attach.default(bufnr)  --[reference:1]

                -- Opciones para los nuevos mapeos (buffer-local)
                local opts = { buffer = bufnr, noremap = true, silent = true, nowait = true }

                -- Sobrescribe 'H' (que es lo que llega al pulsar <S-h>) para redimensionar
                vim.keymap.set("n", "H", ":vertical resize -2<CR>", opts)

                -- Sobrescribe 'L' (que es lo que llega al pulsar <S-l>) para redimensionar
                vim.keymap.set("n", "L", ":vertical resize +2<CR>", opts)

                -- Si también quieres redimensionar en horizontal dentro del árbol:
                -- vim.keymap.set("n", "K", ":resize -2<CR>", opts)
                -- vim.keymap.set("n", "J", ":resize +2<CR>", opts)
                
                -- NUEVA TECLA para alternar archivos ocultos (ejemplo con 'gh')
                vim.keymap.set("n", "vh", api.tree.toggle_hidden_filter, opts)
            end,
        })
    end,
}
