vim.pack.add({
	{ src = 'https://github.com/nvim-telescope/telescope.nvim'},
	{ src = 'nvim-lua/plenary.nvim'},
	{ src = 'nvim-telescope/telescope-fzf-native.nvim', build = 'make'},
})

local builtin = require('telescope.builtin')

require('telescope').setup({
	defaults = {
		return_buffer_after_selection = true,
	},
})

vim.keymap.set('n', '<leader>fd', builtin.find_files, {desc = 'Telescope Find All files'})
vim.keymap.set('n', '<leader>ff', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fg', builtin.oldfiles, { desc = 'Telescope file history' })
vim.keymap.set('n', '<leader>qq', builtin.quickfix, { desc = 'Telescope fix' })
vim.keymap.set('n', '<leader>xx', builtin.diagnostics, { desc = 'Show diagnostics' })

--	vim.keymap.set('n', '<leader>xq', function()
--	  vim.lsp.diagnostic.set_loclist({ open_loclist = false })
--	  builtin.loclist({})
--	end, { desc = 'Diagnostics to quickfix' })
vim.keymap.set('n', '<leader>tq', function()
	builtin.grep_string({
		search = 'TODO',
		initial_mode = 'normal',
	})
end, { desc = 'Grep TODOs to quickfix' })

