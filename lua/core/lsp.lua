vim.pack.add({
  { src = 'https://github.com/neovim/nvim-lspconfig' },
})

vim.lsp.config( 'clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'h' },
})

vim.lsp.enable({ 'clangd', 'lua_lsp', 'gopls', 'ts_ls' })

vim.opt.autocomplete = true
vim.opt.complete:append('o')

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })

    -- gra - code action
    -- grn - rename
    -- grr - references
    -- gri - implementation
    -- K   - hover
  end
})

vim.opt.completeopt = { 'menuone', 'noselect' }

vim.o.pumheight = 4
vim.o.pumborder = 'rounded'

