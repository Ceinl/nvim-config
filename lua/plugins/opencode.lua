vim.pack.add({
  { src = "https://github.com/NickvanDyke/opencode.nvim" },
})

vim.o.autoread = true

vim.g.opencode_opts = {
  -- твої опції якщо треба
}

vim.keymap.set({ "n", "x" }, "<leader>a", function()
  require("opencode").ask("@this: ", { submit = true })
end, { desc = "Ask opencode" })

vim.keymap.set({ "n", "x" }, "<leader>x", function()
  require("opencode").select()
end, { desc = "Select opencode action" })

vim.keymap.set({ "n", "t" }, "<leader>.", function()
  require("opencode").toggle()
end, { desc = "Toggle opencode" })

vim.keymap.set({ "n", "x" }, "go", function()
  return require("opencode").operator("@this ")
end, { expr = true })

vim.keymap.set("n", "goo", function()
  return require("opencode").operator("@this ") .. "_"
end, { expr = true })

vim.keymap.set("n", "<S-C-u>", function()
  require("opencode").command("session.half.page.up")
end)

vim.keymap.set("n", "<S-C-d>", function()
  require("opencode").command("session.half.page.down")
end)

vim.keymap.set("n", "+", "<C-a>", { noremap = true })
vim.keymap.set("n", "-", "<C-x>", { noremap = true })
