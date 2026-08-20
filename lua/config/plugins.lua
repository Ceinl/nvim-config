vim.pack.add({
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/Mofiqul/vscode.nvim' },
    { src = 'https://github.com/folke/noice.nvim' },
    { src = 'https://github.com/MunifTanjim/nui.nvim' },
    { src = 'https://github.com/lukas-reineke/indent-blankline.nvim' },
    { src = 'https://github.com/akinsho/bufferline.nvim' },
    { src = 'https://github.com/goolord/alpha-nvim' },
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/williamboman/mason.nvim' },
	{ src = 'https://github.com/williamboman/mason-lspconfig.nvim' },
	{ src = 'https://github.com/Saghen/blink.cmp' },
	{ src = 'https://github.com/L3MON4D3/LuaSnip' },
	{ src = 'https://github.com/lewis6991/gitsigns.nvim' },
	{ src = 'https://github.com/kdheepak/lazygit.nvim' },
	{ src = 'https://github.com/numToStr/Comment.nvim' },
	{ src = 'https://github.com/jwalton512/vim-blade' },
})

require('config.plugins.telescope')
require('config.plugins.treesitter')

require('blink.cmp').setup({
	completion = {
		accept = { auto_brackets = { enabled = true } },
	},
	fuzzy = {
		implementation = 'lua',
	},
	keymap = {
		['<CR>'] = { 'accept', 'fallback' },
		['<Tab>'] = { 'select_next', 'fallback' },
		['<S-Tab>'] = { 'select_prev', 'fallback' },
		['<C-n>'] = { 'select_next', 'fallback' },
		['<C-p>'] = { 'select_prev', 'fallback' },
		['<C-y>'] = { 'accept', 'fallback' },
	},
	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},
	snippets = {
		expand = function(snippet)
			require('luasnip').lsp_expand(snippet)
		end,
		active = function()
			return require('luasnip').jumpable(1)
		end,
		select = function(item)
			require('luasnip').select_next(item)
		end,
	},
})

vim.o.background = 'dark'
local c = require('vscode.colors').get_colors()
require('vscode').setup({
    transparent = true,
    italic_comments = true,
    italic_inlayhints = true,
    underline_links = true,
    disable_nvimtree_bg = true,
    terminal_colors = true,
    color_overrides = { vscLineNumber = '#FFFFFF', },
    group_overrides = { Cursor = { fg=c.vscDarkBlue, bg=c.vscLightGreen, bold=true }, }
})

--require('').setup{
--}

require('noice').setup({
	cmdline = {
		view = "cmdline_popup",
	},
	messages = {
		view = "mini",
	},
	routes = {
		{ view = 'mini', filter = { event = 'msg_showmode' } },
	},
})
require('mason').setup{ }
require('mason-lspconfig').setup({
	ensure_installed = { 'lua_ls', 'ts_ls', 'gopls', 'intelephense', 'tailwindcss', 'html', 'cssls' },
})

vim.cmd.colorscheme "vscode"

require('lualine').setup {
    options = {
        theme = 'vscode',
        section_separators = '',
        component_separators = '',
    }
}

vim.schedule(function()
	require('gitsigns').setup()
	require('Comment').setup()
end)

vim.keymap.set('n', '<leader>gg', ':LazyGit<CR>', { desc = 'Open LazyGit' })

local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')

dashboard.section.header.val = {
    [[                                  __                  ]],
    [[     ___     ___    ___   __  __ /\_\    ___ ___    ]],
    [[    / _ `\  / __`\ / __`\/\ \/\ \\/\ \  / __` __`\   ]],
    [[   /\ \/\ \/\  __//\ \___\ \ \ \_\\ \ \/\ \/\ \/\ \  ]],
    [[   \ \ \_/\ \____\ \____/\ \____/ \_\ \_\ \_\ \_\ \  ]],
    [[    \/_/  \/____/\/___/ \/___/   \/_/\/_/\/_/\/_/   ]],
}

dashboard.section.buttons.val = {
    dashboard.button("e", "  New file", ":ene <BAR>startinsert <CR>"),
    dashboard.button("SPC f f", "󰈞  Find file"),
    dashboard.button("SPC f h", "󰎙  Find help"),
    dashboard.button("SPC f r", "󰗚  Recent files"),
    dashboard.button("q", "󰗼  Quit", ":qa<CR>"),
}

alpha.setup(dashboard.opts)

vim.keymap.set('n', '<leader>a', ':Alpha<CR>')
