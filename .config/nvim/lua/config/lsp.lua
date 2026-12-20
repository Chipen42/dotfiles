-- 语言服务器连上当前文件后，如果它支持补全，就打开自动补全。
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

-- 下面只写和 nvim-lspconfig 默认值不同的设置。
-- clangd：保留后台索引，用 compile_flags.txt 等文件判断项目根目录。
vim.lsp.config("clangd", {
    cmd = { "clangd", "--background-index" },
    root_markers = { { "compile_commands.json", "compile_flags.txt", ".clangd" }, ".git", "Makefile" },
})

-- HTML：允许带占位符的补全，例如插入一对标签后把光标放到中间。
vim.lsp.config("html", {
    capabilities = {
        textDocument = { completion = { completionItem = { snippetSupport = true } } },
    },
})

-- 加新语言：先安装服务器，再把配置名加到下面（用 :help lspconfig-all 查）。
-- 如果默认配置够用，像 basedpyright 一样直接加名字，不用另外写 vim.lsp.config。
vim.lsp.enable({ "basedpyright", "clangd", "html" })
