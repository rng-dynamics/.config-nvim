-- https://github.com/stevearc/conform.nvim
local status_ok, conform = pcall(require, "conform")
if not status_ok then
    return
end

conform.setup {
    formatters_by_ft = {
        markdown = { "mdformat" },
    },
    formatters = {
        mdformat = {
            -- Run from the file's directory so mdformat finds the project's .mdformat.toml
            cwd = function(_, ctx)
                return ctx.dirname
            end,
        },
    },
}

-- Use conform's formatters, or the language server if there are none for this filetype.
vim.api.nvim_create_user_command("Format", function()
    conform.format { async=true, lsp_format = "fallback" }
end, {desc = "Format buffer" })
