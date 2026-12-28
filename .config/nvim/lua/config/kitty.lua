if not vim.env.KITTY_WINDOW_ID or vim.env.TMUX or vim.uv.guess_handle(1) ~= "tty" then
    return
end

local shell_dir = vim.uv.cwd()
local reported_dir
local group = vim.api.nvim_create_augroup("KittyWorkingDirectory", { clear = true })

local function report(dir)
    if dir and dir ~= reported_dir then
        io.stdout:write("\027]7;", vim.uri_from_fname(dir), "\027\\")
        io.stdout:flush()
        reported_dir = dir
    end
end

vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "BufFilePost", "DirChanged", "VimResume", "UIEnter" }, {
    group = group,
    callback = function()
        local dir
        if vim.bo.filetype == "oil" then
            dir = require("oil").get_current_dir()
        elseif vim.bo.buftype == "" then
            local name = vim.api.nvim_buf_get_name(0)
            if name ~= "" then
                dir = vim.fs.dirname(name)
            end
        end
        report(dir and vim.fn.isdirectory(dir) == 1 and dir or vim.fn.getcwd())
    end,
})

vim.api.nvim_create_autocmd({ "VimSuspend", "VimLeavePre" }, {
    group = group,
    callback = function()
        report(shell_dir)
    end,
})
