-- NOTE: pack hooks early autocmds

-- build step for fff
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "fff" and (kind == "install" or kind == "update") then
            if not ev.data.active then vim.cmd.packadd("fff") end
            require("fff.download").download_or_build_binary()
        end
    end,
})

-- auto run :TSUpdate on first install or when parsers change
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(event)
        -- only run on nvim-treesitter updates/installs
        if event.data.spec and event.data.spec.name == "nvim-treesitter" and (event.data.kind == "install" or event.data.kind == "update") then
            -- force load plugin if it's not active yet (for vim.pack)
            if not event.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            -- run :TSUpdate (:TSUpdateSync for blocking)
            vim.cmd("TSUpdate")
        end
    end,
})

