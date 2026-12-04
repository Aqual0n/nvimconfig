-- Plugin list. Neovim installs and loads these plugins with vim.pack.
-- Refer to `:help vim.pack`.
--
-- Add a plugin:    add a line to the list, then restart Neovim.
-- Update plugins:  `:lua vim.pack.update()`, then `:write` to accept or `:quit` to cancel.
-- Remove a plugin: delete its line, restart Neovim, then `:lua vim.pack.del({ 'name' })`.
--
-- The file nvim-pack-lock.json records the exact revision of each plugin.
-- Keep that file in git. It gives all machines the same plugin versions.
--
-- The config for each plugin is in after/plugin/.

local function gh(repo)
    return 'https://github.com/' .. repo
end

-- After a plugin update, nvim-treesitter must update its parsers.
-- This autocmd must exist before the first vim.pack.add() call.
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind == 'update' then
            vim.cmd('TSUpdate')
        end
    end,
})

vim.pack.add({
    -- Colorscheme
    gh('folke/tokyonight.nvim'),

    -- Navigation
    gh('nvim-lua/plenary.nvim'), -- Library that telescope and harpoon use
    { src = gh('nvim-telescope/telescope.nvim'), version = vim.version.range('*') }, -- Latest release tag
    gh('viniarck/telescope-tmuxdir.nvim'),
    { src = gh('ThePrimeagen/harpoon'), version = 'harpoon2' },

    -- Syntax
    gh('nvim-treesitter/nvim-treesitter'),
    gh('nvim-treesitter/nvim-treesitter-context'),

    -- Git
    gh('tpope/vim-fugitive'),
    gh('CoreyKaylor/diffbandit.nvim'),

    -- Editing
    gh('okuuva/auto-save.nvim'),
    gh('mbbill/undotree'),
    gh('windwp/nvim-autopairs'),

    -- LSP
    gh('neovim/nvim-lspconfig'),
    gh('mason-org/mason.nvim'),
    gh('mason-org/mason-lspconfig.nvim'),

    -- Completion
    gh('hrsh7th/nvim-cmp'),
    gh('hrsh7th/cmp-nvim-lsp'),
    gh('hrsh7th/cmp-buffer'),
    gh('hrsh7th/cmp-path'),
    gh('hrsh7th/cmp-cmdline'),
    gh('L3MON4D3/LuaSnip'),
    gh('saadparwaiz1/cmp_luasnip'),
})
