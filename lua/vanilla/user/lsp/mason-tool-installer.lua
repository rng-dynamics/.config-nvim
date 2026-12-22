-- https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim

local status_ok, mason_tool_installer = pcall(require, "mason-tool-installer")
if not status_ok then
  return
end

-- Mason installs only mdformat itself, so add its plugins to the same virtualenv.
-- This also runs after updates, because Mason recreates the virtualenv.
require("mason-registry"):on("package:install:success", vim.schedule_wrap(function(pkg)
    if pkg.name ~= "mdformat" then
        return
    end
    local python = vim.fn.stdpath "data" .. "/mason/packages/mdformat/venv/bin/python"
    vim.system(
        { python, "-m", "pip", "install", "mdformat-gfm", "mdformat-frontmatter" },
        { text = true },
        vim.schedule_wrap(function(result)
            if result.code == 0 then
                vim.notify "mdformat plugins installed"
            else
                vim.notify("mdformat plugins failed to install:\n" .. result.stderr, vim.log.levels.ERROR)
            end
        end)
    )
end))

mason_tool_installer.setup({

ensure_installed = {
    { "clangd", version = "23.1.0" }, --  "19.1.2"
    { "clang-format", version = "23.1.8" }, --  "19.1.4"
    -- "python-lsp-server",
    "lua-language-server",
    "cpplint",
    -- "luacheck",
    "basedpyright",
    "ruff",
    "mdformat"
}

})
