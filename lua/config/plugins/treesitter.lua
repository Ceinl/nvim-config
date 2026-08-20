vim.pack.add({
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', build = ':TSUpdate' },
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects' },
})

local parsers = {
    'bash',
    'blade',
    'css',
    'go',
    'html',
    'javascript',
    'json',
    'lua',
    'php',
    'phpdoc',
    'sql',
    'tsx',
    'typescript',
    'vim',
    'vimdoc',
    'yaml',
}

require('nvim-treesitter').setup()

vim.defer_fn(function()
    require('nvim-treesitter').install(parsers)
end, 100)

vim.api.nvim_create_autocmd('FileType', {
    pattern = parsers,
    callback = function()
        vim.treesitter.start()
    end,
})
