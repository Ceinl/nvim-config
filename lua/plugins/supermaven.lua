vim.pack.add({
    { src = 'https://github.com/supermaven-inc/supermaven-nvim' },
})

require('supermaven-nvim').setup({
    keymaps = {
        accept_suggestion = "<Tab>",
        clear_suggestion = "<C-]>",
        accept_word = "<C-j>",
    },
})
