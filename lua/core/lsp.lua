vim.pack.add({
  { src = 'https://github.com/neovim/nvim-lspconfig' },
})

vim.lsp.config( 'clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'h' },
})

vim.lsp.enable({ 'clangd', 'lua_lsp', 'gopls' })

vim.opt.autocomplete = true
vim.opt.complete:append('o')

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(e)
    local client = assert(vim.lsp.get_client_by_id(e.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, e.buf, { autotrigger = true })
    end
  end
})

vim.opt.completeopt = { 'menuone', 'noselect' }

vim.o.pumheight = 4
vim.o.pumborder = 'rounded'

