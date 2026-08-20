vim.pack.add({
    { src = 'https://github.com/nvim-telescope/telescope.nvim', tag = '0.1.8' },
    { src = 'https://github.com/nvim-lua/plenary.nvim' },
    { src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
})

local telescope = require('telescope')
telescope.setup({
    extensions = {
        fzf = {}
    },
    pickers = {
        find_files = {
            hidden = true,
        },
    },
})

telescope.load_extension('fzf')

vim.keymap.set("n", "<leader>fd", function()
    require('telescope.builtin').find_files({ hidden = false})
end)

pcall(function()
    require("plugins.telescope.multigrep").setup()
end)
