require('blink.cmp').setup({
    keymap = { preset = 'super-tab' },
    appearance = { use_nvim_cmp_as_default = true },
    completion = {
        accept = { auto_brackets = { enabled = true } },
    },
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
    signature = { enabled = true },
})

require('nvim-autopairs').setup({
    check_ts = true,
    disable_filetype = { 'TelescopePrompt', 'spectre_panel' },
})
