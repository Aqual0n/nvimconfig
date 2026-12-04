require('auto-save').setup({
    -- Save only normal file buffers.
    -- Some plugin windows, for example the harpoon menu, close when they are written.
    condition = function(buf)
        return vim.bo[buf].buftype == ''
    end,
})
