local ft = { "markdown", "vimwiki", "codecompanion", "codecompanion_chat_input" }

require("markview").setup({
    preview = {
        filetypes = ft,
        ignore_buftypes = {},
    },
    latex = { enable = false },
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = ft,
    callback = function(args)
        local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { desc = desc, silent = true, buffer = args.buf })
        end
        map("<leader>mp", "<cmd>Markview splitToggle<cr>", "Markdown Preview (split)")
        map("<leader>mt", "<cmd>Markview toggle<cr>", "Toggle Buffer Rendering")
        map("<leader>tm", "<cmd>Markview Toggle<cr>", "Toggle Markdown Rendering")
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function(args)
        vim.opt_local.suffixesadd:append(".md")
        vim.keymap.set("n", "gf", function()
            if #vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/definition" }) > 0 then
                vim.lsp.buf.definition()
            else
                vim.cmd("normal! gf")
            end
        end, { desc = "Follow Link / Goto File", silent = true, buffer = args.buf })
    end,
})
