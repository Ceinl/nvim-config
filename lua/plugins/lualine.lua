
vim.pack.add({
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
})

require('lualine').setup {
    options = {
        theme = 'ayu_dark',
        section_separators = '',
        component_separators = '',
    }
}
