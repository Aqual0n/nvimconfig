local cmp = require'cmp'

cmp.setup({
    snippet = {
        expand = function(args)
            require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
        end,
    },
    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'luasnip' }
    }, {
        { name = 'buffer' },
    })
})

cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = 'buffer' }
    }
})

-- For `:Git pull <remote> ` and `:Git fetch <remote> `, fugitive gets the branch
-- names with `git ls-remote`. That is a network call, and automatic completion
-- runs it on each key press. This function finds that position in the command line.
local function is_remote_branch_argument()
    local subcommand, arguments = vim.fn.getcmdline():match('^%s*Gi?t?!?%s+(%a+)%s+(.*)$')
    if subcommand ~= 'pull' and subcommand ~= 'fetch' then
        return false
    end
    -- The remote name is the first argument that is not an option.
    -- The branch argument starts after the space that follows it.
    return (' ' .. arguments):match('%s[^%-%s]%S*%s') ~= nil
end

-- A copy of the `cmdline` source that gives no items for remote branch names.
local cmdline_source = require('cmp_cmdline').new()
local complete = cmdline_source.complete
cmdline_source.complete = function(self, params, callback)
    if is_remote_branch_argument() then
        return callback({ isIncomplete = true, items = {} })
    end
    return complete(self, params, callback)
end
cmp.register_source('cmdline_without_remote_branches', cmdline_source)

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = 'path' }
    }, {
        { name = 'cmdline_without_remote_branches' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
})
