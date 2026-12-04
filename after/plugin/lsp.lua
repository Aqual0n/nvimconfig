local mason_installed = {
    --lua
    'lua_ls',
    --vue
    'vue_ls',
    'vtsls',
    --js
    'eslint',
    --css
    'tailwindcss',
    'cssls',
}

local other_servers = { 'rust_analyzer', 'ruby_lsp' }

require('mason').setup()
require('mason-lspconfig').setup({
    ensure_installed = mason_installed,
    automatic_enable = false,
})

vim.lsp.enable(mason_installed)
vim.lsp.enable(other_servers)
