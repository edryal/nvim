---
-- Toggle lsp features. Affects if the lsp + tools for these languages are downloaded and enabled
---
return {
    java = {
        enabled = true,
        springboot = true,

        -- "jdtls" | "intellij"
        lsp = "jdtls"
    },
    go = {
        enabled = true
    },
    cpp = {
        enabled = true
    },
    rust = {
        enabled = true
    },
    web = {
        enabled = true
    },
    python = {
        enabled = true
    },
    markdown = {
        enabled = true
    },
    devops = {
        enabled = true
    },
    database = {
        enabled = true
    },
    ai = {
        enabled = true
    },
    discord_presence = {
        enabled = true
    },
    leetcode = {
        enabled = true
    }
}
