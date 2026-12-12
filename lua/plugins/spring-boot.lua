require("spring_boot").setup()

-- Fix "either a result or an error must be sent" from jdtls:
-- these commands return nil, so return vim.NIL instead.
for name, fn in pairs(vim.lsp.commands) do
    if name:match("^vscode%-spring%-boot%.") then
        ---@type fun(...): any
        local wrapped = function(...)
            local result = fn(...)
            if result == nil then
                return vim.NIL
            end
            return result
        end
        vim.lsp.commands[name] = wrapped
    end
end
