-- Used by Kitty's copy-mode overlay, with its ANSI screen and history on stdin.
local api = vim.api
local buf, win = api.nvim_get_current_buf(), api.nvim_get_current_win()
local line_count = api.nvim_buf_line_count(buf)
local scrolled, x, y, rows = (vim.env.KITTY_PIPE_DATA or ""):match("^(%d+):(%d+),(%d+):(%d+),%d+$")

vim.o.laststatus = 0
vim.o.cmdheight = 0

-- fix clipboard can't bring out bug
vim.g.clipboard = "osc52"
vim.o.clipboard = "unnamedplus"

vim.o.virtualedit = "all"
vim.keymap.set("n", "q", "<Cmd>qa!<CR>", { buffer = buf })
api.nvim_open_term(buf)
vim.bo[buf].modified = false

if not rows then
    return
end

local live_top = math.max(1, line_count - tonumber(rows) + 1)
local top = math.max(1, live_top - tonumber(scrolled))
local row = live_top + tonumber(y) - 1
local column = tonumber(x)
if row >= top + tonumber(rows) then
    -- When reading older history, the live terminal cursor may be offscreen.
    row, column = top, 1
end

-- nvim_open_term renders the initial ANSI text asynchronously.
api.nvim_buf_attach(buf, false, {
    on_lines = function()
        vim.schedule(function()
            if not api.nvim_win_is_valid(win) or api.nvim_win_get_buf(win) ~= buf then
                return
            end
            local text = api.nvim_buf_get_lines(buf, row - 1, row, false)[1]
            if not text then
                return
            end
            local width = vim.fn.strdisplaywidth(text)
            local col = column > width and #text or vim.fn.virtcol2col(win, row, column) - 1
            api.nvim_win_call(win, function()
                vim.fn.winrestview({
                    topline = top,
                    lnum = row,
                    col = col,
                    coladd = math.max(0, column - width - 1),
                })
            end)
        end)
        return true
    end,
})
