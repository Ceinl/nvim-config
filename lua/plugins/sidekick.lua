
vim.pack.add({
  { src = "https://github.com/folke/sidekick.nvim" },
})

require("sidekick").setup({
})

vim.keymap.set("i", "<tab>", function()
  if require("sidekick").nes_jump_or_apply() then
    return ""
  else
    return "<tab>"
  end
end, { expr = true, desc = "Goto/Apply Next Edit Suggestion" })

vim.keymap.set("n", "<c-.>", function()
  require("sidekick.cli").focus()
end, { desc = "Sidekick Switch Focus" })

vim.keymap.set("n", "<leader>aa", function()
  require("sidekick.cli").toggle({ focus = true })
end, { desc = "Sidekick Toggle CLI" })

vim.keymap.set("n", "<leader>ap", function()
  require("sidekick.cli").select_prompt()
end, { desc = "Sidekick Ask Prompt" })
