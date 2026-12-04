local M = {}

function M.peek_decode()
    local w = vim.api.nvim_get_current_win()
    local c = vim.api.nvim_win_get_cursor(w)
    local pos = c[2] + 1
    local line = vim.api.nvim_get_current_line()

    local current_char = string.sub(line, pos, pos)
    if not string.match(current_char, '[A-Za-z0-9+/=]') then
        vim.notify('Not on Base64 string.', "info")
        return
    end

    local start = pos
    if pos > 1 then
        for i = pos - 1, 1, -1 do
            if string.match(string.sub(line, i, i), '[A-Za-z0-9+/=]') then
                start = i
            else
                break
            end
        end
    end

    local end_ = pos
    if pos < string.len(line) then
        for i = pos + 1, string.len(line) do
            if string.match(string.sub(line, i, i), '[A-Za-z0-9+/=]') then
                end_ = i
            else
                break
            end
        end
    end

    vim.print(vim.base64.decode(string.sub(line, start, end_)))
end

return M
