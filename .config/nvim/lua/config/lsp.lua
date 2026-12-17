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

vim.lsp.config("basedpyright", {
    cmd = { "basedpyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { "pyproject.toml", ".git" },
})

vim.lsp.config("clangd", {
    cmd = { "clangd", "--background-index" },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = { { "compile_commands.json", "compile_flags.txt", ".clangd" }, ".git", "Makefile" },
})

local html_capabilities = vim.lsp.protocol.make_client_capabilities()
html_capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("html", {
    cmd = { "vscode-html-language-server", "--stdio" },
    filetypes = { "html" },
    root_markers = { "package.json", ".git" },
    capabilities = html_capabilities,
})

vim.lsp.enable({ "basedpyright", "clangd", "html" })
