-- Treesitter: parsers and syntax highlighting.
-- nvim-treesitter installs the parsers. Neovim does the highlighting.
-- Parser installation needs the tree-sitter CLI and a C compiler.
local treesitter = require('nvim-treesitter')

local function start_highlighting(bufnr, lang)
    if vim.api.nvim_buf_is_loaded(bufnr) and vim.treesitter.language.add(lang) then
        vim.treesitter.start(bufnr, lang)
    end
end

-- Start treesitter highlighting when a file opens.
-- If the parser for the language is not installed, install it first.
vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
            return
        end

        if vim.treesitter.language.add(lang) then
            vim.treesitter.start(args.buf, lang)
        elseif vim.list_contains(treesitter.get_available(), lang) then
            treesitter.install(lang):await(vim.schedule_wrap(function()
                start_highlighting(args.buf, lang)
            end))
        end
    end,
})
