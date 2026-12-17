vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp_completion", { clear = true }),
    callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client:supports_method("textDocument/completion", event.buf) then
            vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
            if vim.bo[event.buf].omnifunc == "v:lua.vim.lsp.omnifunc" then
                vim.api.nvim_buf_call(event.buf, function()
                    vim.opt_local.complete:prepend("o")
                end)
            end
        end
    end,
})

-- Use nvim-lspconfig defaults except for these overrides.
vim.lsp.config("clangd", {
    cmd = { "clangd", "--background-index" },
    root_markers = { { "compile_commands.json", "compile_flags.txt", ".clangd" }, ".git", "Makefile" },
})

vim.lsp.config("html", {
    capabilities = {
        textDocument = { completion = { completionItem = { snippetSupport = true } } },
    },
})

vim.lsp.enable({ "basedpyright", "clangd", "html" })
