-- =====================================================================
-- Telescope Configuration & Workspace Indexing
-- =====================================================================
local telescope = require('telescope')

telescope.setup({
    defaults = {
        -- Clean side-by-side split layout for your monitors
        layout_strategy = 'horizontal',
        layout_config = { width = 0.85, height = 0.80, horizontal = { preview_width = 0.45 } },
        
        -- Ignore heavy dependency and build directories
        file_ignore_patterns = { 
            "node_modules/.*", 
            "%.git/.*", 
            "target/.*", 
            "dist/.*",
            "build/.*" 
        },
    },
    extensions = {
        -- Initialize the compiled C-sorter for near-instant matching
        fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
        },
        -- Configure your multi-repo workspace tracking folder
        project = {
            base_dirs = {
                -- Track both standard workspaces and swjs-managed worktrees
                { path = '~/Pushly/Kiro-Workspaces/', max_depth = 4 },
                { path = '~/.swjs/worktrees/', max_depth = 4 },
            },
            hidden_files = false,
            theme = "dropdown",
            -- Forces Neovim to shift its global current working directory (cwd)
            -- the absolute second you select a project from the dropdown list
            on_project_selected = function(prompt_bufnr)
                local project_actions = require("telescope._extensions.project.actions")
                project_actions.change_working_directory(prompt_bufnr, false)
            end
        }
    }
})

-- Explicitly tell Telescope to activate the compiled extensions
telescope.load_extension('fzf')
telescope.load_extension('project')

-- =====================================================================
-- Highly Ergonomic Search Shortcuts (Space + f series)
-- =====================================================================
local builtin = require('telescope.builtin')

-- Core text and file searching loops
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = "Fuzzy Find: Files" })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Fuzzy Find: Text Search (Grep)" })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Fuzzy Find: Open Tabs/Buffers" })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = "Fuzzy Find: Neovim Help Documentation" })

-- Active LSP diagnostic error finder
vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = "Fuzzy Find: Project Code Errors" })

-- The Master Project Switcher (Switch worktrees/repos instantly)
vim.keymap.set('n', '<leader>fp', ":Telescope project<CR>", { silent = true, desc = "Workspace: Switch Active Project" })
