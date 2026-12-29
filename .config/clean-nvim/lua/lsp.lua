vim.pack.add{
  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = 'https://github.com/mfussenegger/nvim-jdtls'},
}


vim.lsp.config('texlab', {
    cmd = { "texlab" },
    filetypes = { "tex", "bib" },
    settings = {
        texlab = {
            diagnostics = {
                ignoredPatterns = { [[Underfull \\hbox]] },
            },
        },
    },
})

vim.lsp.enable({
    "clangd",
    "lua_ls",
    "jdtls",
    "pyright",
    "texlab",
})

vim.pack.add({ 'https://github.com/saghen/blink.lib', 'https://github.com/saghen/blink.cmp' })
local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup()

