require('mason').setup()
local mason_lspconfig = require('mason-lspconfig')

mason_lspconfig.setup({
    ensure_installed = { 'ts_ls', 'html', 'cssls', 'pyright', 'rust_analyzer' }
})

local capabilities = require('blink.cmp').get_lsp_capabilities()

local server_settings = {
    ts_ls = {
        javascript = { 
            inlayHints = { includeInlayParameterNameHints = "all", includeInlayVariableTypeHints = true, includeInlayFunctionLikeReturnTypes = true, autoImports = true },
            preferences = { importModuleSpecifierPreference = "relative" }
        },
        typescript = { 
            inlayHints = { includeInlayParameterNameHints = "all", includeInlayVariableTypeHints = true, includeInlayFunctionLikeReturnTypes = true, autoImports = true },
            preferences = { importModuleSpecifierPreference = "relative" }
        },
        typescriptreact = { 
            inlayHints = { includeInlayParameterNameHints = "all", includeInlayVariableTypeHints = true, includeInlayFunctionLikeReturnTypes = true, autoImports = true },
            preferences = { importModuleSpecifierPreference = "relative" }
        },
    },
    rust_analyzer = {
        ["rust-analyzer"] = { inlayHints = { bindingModeHints = { enable = true }, closureReturnTypeHints = { enable = "always" }, typeHints = { enable = true }, parameterHints = { enable = true } } },
    },
}

vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'LSP: Rename Symbol Workspace-wide' })
vim.keymap.set("n", "<leader>th", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle Inlay Hints" })

vim.lsp.config('*', { capabilities = capabilities })

for _, server in ipairs(mason_lspconfig.get_installed_servers()) do
    vim.lsp.config(server, {
        capabilities = capabilities,
        settings = server_settings[server] or {}
    })
    vim.lsp.enable(server)
end

