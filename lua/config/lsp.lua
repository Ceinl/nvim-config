local capabilities = vim.lsp.protocol.make_client_capabilities()

local has_blink, blink = pcall(require, 'blink.cmp')
if has_blink then
	capabilities = blink.get_lsp_capabilities(capabilities)
end

vim.diagnostic.config({
	virtual_text = {
		spacing = 4,
		source = 'if_many',
	},
	float = {
		border = 'rounded',
		source = 'always',
	},
	severity_sort = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('config-lsp-attach', { clear = true }),
	callback = function(event)
		local function map(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, {
				buffer = event.buf,
				silent = true,
				desc = desc,
			})
		end

		map('n', 'gd', vim.lsp.buf.definition, 'LSP definition')
		map('n', 'gI', vim.lsp.buf.implementation, 'LSP implementation')
		map('n', 'gr', vim.lsp.buf.references, 'LSP references')
		map('n', 'K', vim.lsp.buf.hover, 'LSP hover')
		map('n', '<leader>rn', vim.lsp.buf.rename, 'LSP rename')
		map({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, 'LSP code action')
		map('n', '<leader>q', vim.diagnostic.setloclist, 'Diagnostics list')
		map('n', '[d', function()
			vim.diagnostic.jump({ count = -1, float = true })
		end, 'Previous diagnostic')
		map('n', ']d', function()
			vim.diagnostic.jump({ count = 1, float = true })
		end, 'Next diagnostic')
	end,
})

vim.lsp.config('lua_ls', {
	capabilities = capabilities,
	settings = {
		Lua = {
			runtime = { version = 'LuaJIT' },
			diagnostics = { globals = { 'vim' } },
			workspace = { library = vim.api.nvim_get_runtime_file('', true) },
			telemetry = { enable = false },
		},
	},
	filetypes = { 'lua' },
})

vim.lsp.config('ts_ls', {
	capabilities = capabilities,
	filetypes = { 'javascript', 'typescript', 'javascriptreact', 'typescriptreact' },
})

vim.lsp.config('gopls', {
	capabilities = capabilities,
	filetypes = { 'go' },
})

vim.lsp.config('intelephense', {
	capabilities = capabilities,
	filetypes = { 'php' },
	root_markers = { 'composer.json', 'artisan', '.git' },
	settings = {
		intelephense = {
			files = {
				associations = { '*.php', '*.phtml' },
				maxSize = 5000000,
			},
		},
	},
})

vim.lsp.config('tailwindcss', {
	capabilities = capabilities,
	filetypes = {
		'blade',
		'html',
		'css',
		'javascript',
		'javascriptreact',
		'typescript',
		'typescriptreact',
		'php',
	},
	settings = {
		tailwindCSS = {
			includeLanguages = {
				blade = 'html',
				php = 'html',
			},
		},
	},
})

vim.lsp.config('html', {
	capabilities = capabilities,
	filetypes = { 'html', 'blade' },
	init_options = {
		provideFormatter = false,
	},
})

vim.lsp.config('cssls', {
	capabilities = capabilities,
	filetypes = { 'css', 'scss', 'less' },
})

vim.lsp.enable({ 'lua_ls', 'ts_ls', 'gopls', 'intelephense', 'tailwindcss', 'html', 'cssls' })
