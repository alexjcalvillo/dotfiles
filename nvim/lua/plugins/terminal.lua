local toggleterm = require('toggleterm')

toggleterm.setup({
    size = 20,
    open_mapping = [[<c-\>]],
    hide_numbers = true,
    shade_filetypes = {},
    shade_terminals = true,
    shading_factor = 2,
    start_in_insert = true,
    insert_mappings = true,
    persist_size = true,
    direction = 'float',
    close_on_exit = true,
    shell = vim.o.shell,
    float_opts = {
        border = 'curved',
        winblend = 3,
    },
})

local Terminal = require('toggleterm.terminal').Terminal

local claude = Terminal:new({ 
    cmd = "claude", -- Uses the globally installed @anthropic-ai/claude-code
    hidden = true,
    direction = "float",
    float_opts = {
        border = "double",
    },
    -- close_on_exit = true,
})

function _claude_toggle()
    claude:toggle()
end

vim.keymap.set("n", "<leader>ac", "<cmd>lua _claude_toggle()<CR>", { silent = true, desc = "AI: Launch Claude Code" })
