-- diffbandit works with its defaults and loads on first use.
-- To change options, call require('diffbandit').setup({ ... }) here.

-- Review all changes in the repository: staged, unstaged, and untracked files.
vim.keymap.set("n", "<leader>gd", "<cmd>DiffBanditGit<CR>")
