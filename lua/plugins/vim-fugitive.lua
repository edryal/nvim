local function split_wins()
    return #vim.tbl_filter(function(w)
        return vim.api.nvim_win_get_config(w).relative == ""
    end, vim.api.nvim_tabpage_list_wins(0))
end

-- restore window sizes after closing :G, otherwise side panels (CodeCompanion) shrink each time
local function status()
    local restore, count = vim.fn.winrestcmd(), split_wins()
    vim.cmd("G")
    if vim.bo.filetype ~= "fugitive" or split_wins() ~= count + 1 then
        return
    end
    vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(vim.api.nvim_get_current_win()),
        once = true,
        callback = function()
            vim.schedule(function()
                if split_wins() == count then
                    vim.cmd(restore)
                end
            end)
        end,
    })
end

vim.keymap.set("n", "<leader>gg", status, { desc = "Fugitive Panel", silent = true })
vim.keymap.set("n", "<leader>gG", "<cmd>Ge:<cr>", { desc = "Fugitive GUI", silent = true })
