-- Visual Selection Code Identation Blocks
vim.keymap.set('v', '<Tab>', '>gv', { noremap = true, silent = true })
vim.keymap.set('v', '<S-Tab>', '<gv', { noremap = true, silent = true })

-- LSP Diagnostics Maps
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { silent = true, desc = 'Show line diagnostic' })
vim.keymap.set('n', '[d', function () vim.diagnostic.jump({ count = -1, float = true }) end, { desc = 'Go to previous diagnostic' })
vim.keymap.set('n', ']d', function () vim.diagnostic.jump({ count = 1, float = true }) end, { desc = 'Go to next diagnostic' })

-- =====================================================================
-- Zellij "Safe Sleep" (Save & Detach)
-- =====================================================================
vim.keymap.set('n', '<leader>zz', function()
    vim.cmd('wa') -- Save all buffers
    if os.getenv("ZELLIJ") then
        -- This sends the 'Detach' action to Zellij without killing the processes
        vim.fn.system("zellij action detach")
    else
        vim.cmd('qa') -- Fallback if not in Zellij
    end
end, { desc = "Zellij: Save All & Detach Session (Safe Sleep)" })
