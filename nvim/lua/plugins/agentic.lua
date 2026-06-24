-- =====================================================================
-- Configure Agentic Sidebar with Session Restoration Picker
-- =====================================================================
local agentic = require('agentic')

agentic.setup({
    provider = 'kiro-acp',
    args = { 
        'acp',
        '--allow-unknown',
    },
    debug = true,
    layout = {
        position = 'right',
        width = 45,
    }
})

local function open_agentic_with_session_picker()
    local has_telescope, pickers = pcall(require, "telescope.pickers")
    local finders = require("telescope.finders")
    local conf = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    if not has_telescope then
        agentic.toggle()
        return
    end

    -- 1. Point directly to your physical cache folder
    local session_dir = vim.fn.expand('~/.kiro/sessions/cli')
    local history = {}

    -- 2. Scan the directory files using native system tools
    local handle = io.popen('ls ' .. session_dir .. ' 2>/dev/null')
    if handle then
        for item in handle:lines() do
            -- Look for metadata files or raw session logs
            if item:match("%.json$") then
                local session_id = item:gsub("%.json$", "")
                local file_path = session_dir .. '/' .. item
                
                -- Read the title or context out of the configuration file payload
                local description = "Previous Session"
                local f = io.open(file_path, "r")
                if f then
                    local content = f:read("*all")
                    f:close()
                    -- Quick regex extract for title/cwd tracking keys inside the JSON
                    description = content:match('"title"%s*:%s*"([^"]+)"') 
                               or content:match('"cwd"%s*:%s*"([^"]+)"') 
                               or "Session Details"
                end

                table.insert(history, { id = session_id, label = description })
            end
        end
        handle:close()
    end

    -- Fall back if the system cache has been fully cleared or isn't populated
    if #history == 0 then
        agentic.toggle()
        return
    end

    -- 3. Render the target list using clean center coordinates
    pickers.new({}, {
        prompt_title = "Restore Local Kiro Cache History",
        finder = finders.new_table({
            results = history,
            entry_maker = function(entry)
                return {
                    value = entry.id,
                    display = string.format("[%s] %s", entry.id:sub(1, 8), entry.label),
                    ordinal = entry.id .. " " .. entry.label,
                }
            end,
        }),
        sorter = conf.generic_sorter({}),
        attach_mappings = function(prompt_bufnr, map)
            actions.select_default:replace(function()
                actions.close(prompt_bufnr)
                local selection = action_state.get_selected_entry()
                
                -- Slide open the panel and restore the history logs over the pipe
                agentic.toggle()

                vim.schedule(function()
                    if vim.fn.exists(':AgenticExecute') == 3 then
                        vim.cmd(string.format('AgenticExecute session/load { "id": "%s" }'))
                    else
                        vim.cmd('normal! ' .. selection.value)
                    end
                end)
            end)
            return true
        end,
    }):find()
end

-- =====================================================================
-- Keymaps (Updated to trigger the picker)
-- =====================================================================

-- Replaces your old toggle with the new histories layout picker
vim.keymap.set('n', '<leader>ai', open_agentic_with_session_picker, { silent = true, desc = 'AI: Open Sidebar (with History Picker)' })

-- =====================================================================
-- Auto-open sidebar when launched from Zellij Dashboard
-- =====================================================================
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        if os.getenv("ZELLIJ_AUTO_AGENT") == "true" then
            vim.schedule(function()
                open_agentic_with_session_picker()
            end)
        end
    end
})

-- Context Controllers (Low-friction file/selection passing remain unchanged)
vim.keymap.set('v', '<leader>ac', agentic.add_selection, { silent = true, desc = 'Add selection to AI context' })
vim.keymap.set('n', '<leader>af', agentic.add_file, { silent = true, desc = 'Add active file to AI context' })
