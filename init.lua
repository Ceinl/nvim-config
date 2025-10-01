-- ========================

-- Core settings
-- ========================
require("config.options")
require("config.keymaps")
require("config.plugins") -- Тут, якщо в тебе якісь глобальні налаштування плагінів

-- ========================
-- LSP
-- ========================
require("lsp.lsp")

-- ========================
-- Plugins
-- ========================
local plugin_files = {
    "cmp",
    "lualine",
    "sidekick",
    "telescope",
    "treesitter",
    "trouble",
    "todocoments",
}

for _, name in ipairs(plugin_files) do
    require("plugins." .. name)
end
