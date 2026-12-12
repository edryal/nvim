local img_clip_opts = {
    prompt_for_file_name = false,
    template = "[Image]($FILE_PATH)",
    use_absolute_path = true,
    dir_path = "/tmp/codecompanion-images",
    relative_to_current_file = false,
    insert_mode_after_paste = false,
}

require("img-clip").setup({
    filetypes = {
        codecompanion = img_clip_opts,
        codecompanion_chat_input = img_clip_opts,
    },
})

require("codecompanion").setup({
    adapters = {
        acp = {
            extend = {
                claude_code = {
                    defaults = {
                        session_config_options = {
                            model = "sonnet",
                            thought_level = "medium",
                        },
                    },
                },
            },
        },
    },

    interactions = {
        chat = { adapter = "claude_code" },
        inline = { adapter = "claude_code" },
        cli = {
            agent = "claude_code",
            agents = {
                claude_code = {
                    cmd = "claude",
                    args = {},
                    resume_args = { "--continue" },
                    description = "Claude Code CLI",
                },
            },
        },
    },

    -- claude code already reads CLAUDE.md / AGENTS.md
    rules = {
        opts = {
            chat = { enabled = false },
            inline = { autoload = {} },
        },
    },

    display = {
        chat = {
            input = { layout = "split" },
            fold_context = true,
        },
    },
})

require("which-key").add({ { "<leader>a", group = "AI" } })

vim.keymap.set({ "n", "v" }, "<leader>at", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "Toggle Chat", silent = true })
vim.keymap.set({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionActions<cr>", { desc = "Actions", silent = true })
vim.keymap.set({ "n", "v" }, "<leader>ai", ":CodeCompanion ", { desc = "Inline Prompt" })
vim.keymap.set("v", "<leader>as", "<cmd>CodeCompanionChat Add<cr>", { desc = "Add Selection to Chat", silent = true })
vim.keymap.set("n", "<leader>aC", "<cmd>CodeCompanionCLI<cr>", { desc = "New Claude Code CLI", silent = true })
vim.keymap.set("n", "<leader>ar", "<cmd>CodeCompanionCodeReview<cr>", { desc = "Review Changes", silent = true })

vim.keymap.set("n", "<leader>ac", function()
    require("codecompanion").toggle_cli()
end, { desc = "Toggle Claude Code CLI", silent = true })

vim.keymap.set({ "n", "v" }, "<leader>ax", function()
    return require("codecompanion").cli("#{this}", { focus = false })
end, { desc = "Send Context to CLI" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = "codecompanion_cli",
    callback = function(ev)
        local opts = { buffer = ev.buf, silent = true }
        vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)
        vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts)
    end,
})

-- paste clipboard images into the chat; falls back to normal text paste
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "codecompanion", "codecompanion_chat_input" },
    callback = function(ev)
        vim.keymap.set("n", "<leader>ap", "<cmd>PasteImage<cr>", { buffer = ev.buf, desc = "Paste image" })
        vim.keymap.set("i", "<C-v>", function()
            if not require("img-clip").paste_image() then
                vim.api.nvim_feedkeys(vim.keycode("<C-r>+"), "n", false)
            end
        end, { buffer = ev.buf, desc = "Paste image or text" })
    end,
})
