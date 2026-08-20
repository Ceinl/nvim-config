vim.filetype.add({
	filename = {
		artisan = 'php',
	},
	pattern = {
		['.*%.blade%.php'] = 'blade',
	},
})

local function project_root(bufnr)
	return vim.fs.root(bufnr or 0, { 'artisan', 'composer.json', '.git' }) or vim.uv.cwd()
end

local function open_terminal(command, cwd)
	vim.cmd('botright split')
	vim.cmd('resize 14')
	vim.fn.termopen(command, { cwd = cwd })
	vim.cmd('startinsert')
end

local function open_output(command, cwd, filetype)
	local result = vim.system(command, {
		cwd = cwd,
		text = true,
	}):wait()

	local lines = vim.split(result.stdout, '\n', { plain = true })

	while #lines > 0 and lines[1] == '' do
		table.remove(lines, 1)
	end

	while #lines > 0 and lines[#lines] == '' do
		table.remove(lines)
	end

	if #lines == 0 then
		lines = { result.stderr ~= '' and result.stderr or 'No output.' }
	end

	vim.cmd('botright split')
	vim.cmd('resize 14')

	local buffer = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_win_set_buf(0, buffer)
	vim.api.nvim_buf_set_lines(buffer, 0, -1, false, lines)
	vim.bo[buffer].buftype = 'nofile'
	vim.bo[buffer].bufhidden = 'wipe'
	vim.bo[buffer].swapfile = false
	vim.bo[buffer].modifiable = false
	vim.bo[buffer].filetype = filetype or ''
	vim.wo.wrap = false
	vim.keymap.set('n', 'q', '<cmd>close<CR>', {
		buffer = buffer,
		silent = true,
		desc = 'Close output',
	})

	if result.code ~= 0 and result.stderr ~= '' then
		vim.notify(result.stderr, vim.log.levels.ERROR)
	end
end

local function executable_or_fallback(root, relative_binary, fallback)
	local binary = root .. '/' .. relative_binary

	if vim.fn.executable(binary) == 1 then
		return binary
	end

	return fallback
end

local function current_file()
	local path = vim.api.nvim_buf_get_name(0)

	if path == '' then
		return nil
	end

	return path
end

vim.api.nvim_create_autocmd('FileType', {
	group = vim.api.nvim_create_augroup('config-php-laravel', { clear = true }),
	pattern = { 'php', 'blade' },
	callback = function()
		vim.bo.expandtab = true
		vim.bo.tabstop = 4
		vim.bo.shiftwidth = 4
		vim.bo.softtabstop = 4

		if vim.bo.filetype == 'blade' then
			vim.bo.commentstring = '{{-- %s --}}'
		else
			vim.bo.commentstring = '// %s'
		end
	end,
})

vim.api.nvim_create_user_command('Artisan', function(opts)
	local root = project_root()
	local command = { 'php', 'artisan' }

	vim.list_extend(command, opts.fargs)
	open_terminal(command, root)
end, {
	nargs = '*',
	desc = 'Run a Laravel Artisan command',
})

vim.api.nvim_create_user_command('Pest', function(opts)
	local root = project_root()
	local command = { 'php', 'artisan', 'test', '--compact' }

	vim.list_extend(command, opts.fargs)
	open_terminal(command, root)
end, {
	nargs = '*',
	complete = 'file',
	desc = 'Run Laravel tests',
})

vim.api.nvim_create_user_command('Pint', function(opts)
	local root = project_root()
	local command = { executable_or_fallback(root, 'vendor/bin/pint', 'pint') }

	if #opts.fargs > 0 then
		vim.list_extend(command, opts.fargs)
	else
		local path = current_file()

		if path and vim.bo.filetype == 'php' then
			table.insert(command, path)
		else
			table.insert(command, '--dirty')
		end
	end

	open_terminal(command, root)
end, {
	nargs = '*',
	complete = 'file',
	desc = 'Format PHP with Laravel Pint',
})

vim.api.nvim_create_user_command('Routes', function()
	local root = project_root()

	open_output({ 'php', 'artisan', 'route:list', '--except-vendor', '--no-ansi' }, root, 'text')
end, {
	desc = 'Show Laravel application routes',
})

vim.keymap.set('n', '<leader>la', ':Artisan ', {
	desc = 'Laravel Artisan',
})

vim.keymap.set('n', '<leader>lt', '<cmd>Pest<CR>', {
	desc = 'Laravel tests',
})

vim.keymap.set('n', '<leader>lf', '<cmd>Pint<CR>', {
	desc = 'Laravel Pint',
})

vim.keymap.set('n', '<leader>lr', '<cmd>Routes<CR>', {
	desc = 'Laravel application routes',
})
