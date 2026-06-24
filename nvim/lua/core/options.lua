vim.g.mapleader = ' '

-- 1. Define palettes for swappable colorschemes
local active_theme = "gruvbox"
local has_theme, theme_mod = pcall(require, "core.theme")
if has_theme then active_theme = theme_mod end

local palettes = {
    gruvbox = {
        bg_dark  = "#1d2021",
        bg_light = "#3c3836",
        fg_light = "#fbf1c7",
        accent_a = "#b8bb26",
        accent_b = "#fabd2f",
        accent_c = "#fb4934",
        -- Statusline specific
        blue     = "#83a598",
        magenta  = "#d3869b",
        green    = "#b8bb26",
        red      = "#fb4934",
        bg1      = "#282828",
        bg2      = "#3c3836",
        bg3      = "#504945",
    },
    catppuccin = {
        bg_dark  = "#181825",
        bg_light = "#313244",
        fg_light = "#cdd6f4",
        accent_a = "#a6e3a1",
        accent_b = "#f9e2af",
        accent_c = "#f38ba8",
        -- Statusline specific
        blue     = "#89b4fa",
        magenta  = "#cba6f7",
        green    = "#a6e3a1",
        red      = "#f38ba8",
        bg1      = "#1e1e2e",
        bg2      = "#313244",
        bg3      = "#45475a",
    }
}

local palette = palettes[active_theme] or palettes.gruvbox

-- 2. Inject custom definitions into Nougat's runtime color engine
local has_nougat, nougat = pcall(require, "nougat")
if has_nougat then
    local color = require("nougat.color")
    local original_get = color.get
    color.get = function(name)
        if not name then
            local full_palette = original_get()
            -- Merge our custom palette into the main table
            for k, v in pairs(palette) do
                full_palette[k] = v
            end
            -- Set standard aliases
            full_palette.bg = palette.bg_dark
            full_palette.fg = palette.fg_light
            full_palette.prefix = palette.accent_a
            full_palette.suffix = palette.bg_light
            return full_palette
        end
        if name == "bg" then return palette.bg_dark end
        if name == "fg" then return palette.fg_light end
        if name == "prefix" then return palette.accent_a end
        if name == "suffix" then return palette.bg_light end
        return palette[name] or original_get(name)
    end
end

vim.opt.termguicolors = true
local colorscheme_to_load = active_theme
if active_theme == "catppuccin" then
    colorscheme_to_load = "catppuccin-mocha"
end
pcall(vim.cmd.colorscheme, colorscheme_to_load)

-- 3. Command to easily swap themes
vim.api.nvim_create_user_command("ToggleTheme", function()
    local theme_file = vim.fn.stdpath("config") .. "/lua/core/theme.lua"
    local current = "gruvbox"
    local has_theme, theme_mod = pcall(require, "core.theme")
    if has_theme then current = theme_mod end
    
    local next_theme = current == "gruvbox" and "catppuccin" or "gruvbox"
    
    local f = io.open(theme_file, "w")
    if f then
        f:write(string.format('-- Options: "gruvbox", "catppuccin"\nreturn "%s"\n', next_theme))
        f:close()
        print("Theme toggled to " .. next_theme .. ". Restart Neovim to apply changes.")
    else
        print("Error: Could not write to " .. theme_file)
    end
end, {})

local has_slanty, _ = pcall(require, 'statusline.slanty')

vim.wo.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- =====================================================================
-- Zellij Integration: Auto-rename tabs/panes on CWD change
-- =====================================================================
local function sync_zellij_name()
    if os.getenv("ZELLIJ") then
        local cwd = vim.fn.getcwd()
        local project_name = vim.fn.fnamemodify(cwd, ":t")
        -- Use zellij action to rename the current tab to the project name
        vim.fn.system(string.format("zellij action rename-tab '%s' > /dev/null 2>&1", project_name))
    end
end

vim.api.nvim_create_autocmd({ "DirChanged", "VimEnter" }, {
    callback = function()
        sync_zellij_name()
    end,
})
