require('blink.cmp').setup({
	preselect = 'item',
	completion = {
		accept = { auto_brackets = { enabled = true } },
	},
	fuzzy = {
		implementation = 'lua',
	},
})