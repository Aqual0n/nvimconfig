return {
    cmd = { "bundle", "exec", "ruby-lsp" },
    init_options = {
        addonSettings = {
            ["Ruby LSP Rails"] = {
                enablePendingMigrationsPrompt = false
            }
        }
    },
    workspace_required = true,
    root_markers = { 'Gemfile' }
}
