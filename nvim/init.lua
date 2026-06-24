-- =====================================================================
-- Neovim Orchestration Core Layer
-- =====================================================================

-- 1. Initialize global plugin package catalog manifest
require('plugins.packages')

-- 2. Configure system preferences, tabstops, & themes (MUST follow leader map)
require('core.options')

-- 3. Load standard editing control keymaps
require('core.keymaps')

-- =====================================================================
-- Subsystem Application Inits
-- =====================================================================
require('plugins.navigation')   -- Neo-tree & Workspaces
require('plugins.completion')   -- Blink & Autopairs
require('plugins.markdown')     -- Markdown Previews
require('plugins.lsp')          -- Mason, Inlay Hints, & Servers
require('plugins.gitsigns')     -- Git Signs Integration
require('plugins.agentic')      -- AI Agent Execution Engine
require('plugins.terminal')     -- Floating Terminals (Claude Code)
require('plugins.telescope')    -- Search and Index Layer
require('plugins.dap')          -- Debugger (DAP)
