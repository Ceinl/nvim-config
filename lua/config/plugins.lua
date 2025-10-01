--require("plugins.lualine")
--require("plugins.telescope")
--require("plugins.treesitter")
--require("plugins.trouble")
--require("plugins.todocoments")
--require("plugins.sidekick")
--require("plugins.cmp")

local plugin_dir = vim.fn.stdpath("config") .. "/lua/plugins"

for _, file in ipairs(vim.fn.readdir(plugin_dir, [[v:val =~ '\.lua$']])) do
  local name = file:gsub("%.lua$", "")
  require("plugins." .. name)
end
