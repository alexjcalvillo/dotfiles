require('neo-tree').setup({
    filesystem = {
        bind_to_cwd = true,
        follow_current_file = { enabled = true },
        sort_function = function (a, b)
            if a.type == b.type then
                return a.last_modified > b.last_modified
            else
                return a.type < b.type
            end
        end,
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false,
            hide_by_name = {
                'node_modules',
            },
        }
    },
    enable_git_status = true,
    window = {
        position = 'left',
        width = 35,
    },
})

require('vscode-workspace').setup({
    workspace_dir = vim.fn.expand('~/Pushly/Kiro-Workspaces/'),
    auto_cd = true,
})

-- Context-Aware File Explorer Toggle
vim.keymap.set('n', '<A-n>', function()
    local ws = require('vscode-workspace')
    if ws and ws.is_active and ws.is_active() then
        local roots = ws.get_roots and ws.get_roots() or {}
        if #roots > 0 then
            vim.cmd('Neotree toggle dir=' .. vim.fn.fnameescape(roots[1]))
        else
            vim.cmd('CW explorer')
        end
    else
        vim.cmd('Neotree toggle')
    end
end, { silent = true, desc = "Toggle Synchronized File Explorer" })
