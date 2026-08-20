vim.keymap.set('n','<leader>e',":e .<CR>")
vim.api.nvim_set_keymap('n', '<leader>w', ':w<CR>', { noremap = true, silent = true })

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.keymap.set("v","K",":m '>-2<CR>gv=gv'")
vim.keymap.set("v","J",":m '>+1<CR>gv=gv'")

vim.cmd([[
  set splitright
  autocmd VimEnter * if &filetype ==# 'netrw' | b 1 | endif
  autocmd BufEnter * if &filetype ==# 'netrw' | setlocal nonumber norelativenumber | endif
]])

