local actions = require("diffview.actions")

require("diffview").setup({
    enhanced_diff_hl = true,
    use_icons = true,
    show_help_hints = false,
    clean_up_buffers = true,
    auto_close_on_empty = true,
    diffopt = { algorithm = "histogram" },
    persist_selections = { enabled = true },
    view = {
        default = { layout = "diff2_horizontal" },
        merge_tool = { layout = "diff3_horizontal", disable_diagnostics = true, winbar_info = true },
        cycle_layouts = { default = { "diff2_horizontal", "diff1_inline" } },
    },
    file_panel = {
        listing_style = "tree",
        win_config = { position = "left", width = "auto" },
    },
    file_history_panel = {
        stat_style = "both",
        date_format = "relative",
    },
    keymaps = {
        view = {
            { "n", "<leader>b",  false },
            { "n", "<leader>gf", actions.toggle_files, { desc = "Toggle File Panel" } },
        },
        file_panel = {
            { "n", "<leader>b",  false },
            { "n", "<leader>gf", actions.toggle_files, { desc = "Toggle File Panel" } },
        },
    },
})

local function toggle_history(args)
    return function()
        if require("diffview.lib").get_current_view() then
            vim.cmd("DiffviewClose")
        else
            vim.cmd("DiffviewFileHistory " .. (args or ""))
        end
    end
end

vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewToggle<cr>", { desc = "Diffview Toggle", silent = true })
vim.keymap.set("n", "<leader>gh", toggle_history("%"), { desc = "File History", silent = true })
vim.keymap.set("n", "<leader>gH", toggle_history(), { desc = "Repo History", silent = true })
vim.keymap.set("n", "<leader>gl", function()
    if require("diffview.lib").get_current_view() then
        vim.cmd("DiffviewClose")
    else
        vim.cmd(".DiffviewFileHistory --follow")
    end
end, { desc = "Line History", silent = true })

vim.keymap.set("n", "<leader>gD", "<cmd>DiffviewOpen origin/HEAD...HEAD --merge-base<cr>",
    { desc = "Diff Branch vs Default", silent = true })

vim.keymap.set("v", "<leader>gl", "<Esc><cmd>'<,'>DiffviewFileHistory --follow<cr>",
    { desc = "Selection History", silent = true })

vim.keymap.set("n", "<leader>go", function()
    require("fzf-lua").git_branches({
        actions = {
            ["enter"] = function(selected)
                local branch = selected[1]:match("^[%*%+]?%s*(%S+)")
                vim.cmd("DiffviewOpen " .. branch .. "...HEAD --merge-base")
            end,
        },
    })
end, { desc = "Diff Against Branch…", silent = true })

vim.keymap.set("n", "<leader>gO", function()
    require("fzf-lua").git_commits({
        actions = {
            ["enter"] = function(selected)
                vim.cmd("DiffviewOpen " .. selected[1]:match("^%S+") .. "^!")
            end,
        },
    })
end, { desc = "Diff a Commit…", silent = true })
