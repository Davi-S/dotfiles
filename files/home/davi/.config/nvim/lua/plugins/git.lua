-- Git: signs and actions for changed lines (gitsigns), and lazygit in a float

return {
    {
        "lewis6991/gitsigns.nvim",
        -- Load right after the first screen is drawn, so it never delays opening a file.
        -- On setup it attaches to buffers that are already open, then to new ones itself.
        event = "VeryLazy",
        config = function()
            require("gitsigns").setup({
                word_diff = true,
                on_attach = function(bufnr)
                    vim.keymap.set(
                        "n",
                        "<leader>gv",
                        "<cmd>Gitsigns preview_hunk<CR>",
                        { buffer = bufnr, desc = "[g]it hunk [v]iew in a popup" }
                    )
                    vim.keymap.set(
                        "n",
                        "<leader>gr",
                        "<cmd>Gitsigns reset_hunk<CR>",
                        { buffer = bufnr, desc = "[g]it hunk [r]eset" }
                    )
                    vim.keymap.set(
                        "n",
                        "<leader>gn",
                        "<cmd>Gitsigns nav_hunk next<CR>",
                        { buffer = bufnr, desc = "[g]it hunk: [n]ext" }
                    )
                    vim.keymap.set(
                        "n",
                        "<leader>gp",
                        "<cmd>Gitsigns nav_hunk prev<CR>",
                        { buffer = bufnr, desc = "[g]it hunk: [p]revious" }
                    )
                end,
            })
        end,
    },
    {
        "kdheepak/lazygit.nvim",
        lazy = true,
        cmd = {
            "LazyGit",
            "LazyGitConfig",
            "LazyGitCurrentFile",
            "LazyGitFilter",
            "LazyGitFilterCurrentFile",
        },
        -- optional for floating window border decoration
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        -- setting the keybinding for LazyGit with 'keys' is recommended in
        -- order to load the plugin when the command is run for the first time
        keys = {
            { "<leader>lg", "<cmd>LazyGit<CR>", desc = "[l]azy[g]it" },
        },
        init = function()
            -- lazygit.nvim ignores 'winborder' and draws a rounded border by
            -- default. Pass it the global border style like every other float
            -- (the value goes straight to nvim_open_win, which accepts it).
            vim.g.lazygit_floating_window_border_chars = vim.o.winborder
        end,
        config = function()
            -- lazygit.nvim positions its float with
            --     row = (vim.o.lines - height) / 2        (lua/lazygit/window.lua)
            -- which centers the *content* inside the *whole* screen. It ignores
            -- the border (2 extra rows) and the command line (rows a float can
            -- never use), so the box ends up half a row too low -- one row more
            -- space above than below, at every terminal size. The column math
            -- happens to come out symmetric, so only `row` is recomputed here.
            local function recenter(win)
                if not win or not vim.api.nvim_win_is_valid(win) then
                    return
                end
                local cfg = vim.api.nvim_win_get_config(win)
                if cfg.relative == "" then
                    return
                end
                local border = (cfg.border and cfg.border ~= "none") and 1 or 0
                -- A float may occupy rows 0 .. (lines - cmdheight - 1)
                local usable = vim.o.lines - vim.o.cmdheight
                local outer = cfg.height + 2 * border
                vim.api.nvim_win_set_config(win, {
                    relative = "editor",
                    row = math.floor((usable - outer) / 2) + border,
                    col = cfg.col,
                    width = cfg.width,
                    height = cfg.height,
                })
            end

            -- Pressing `e` in lazygit opens the file in *this* Neovim, in the window
            -- lazygit was opened from (not in a nested Neovim, nor in a new tab).
            -- lazygit's os.edit / os.editAtLine (~/.config/lazygit/config.yml) call
            --     nvim --server "$NVIM" --remote-expr "v:lua.lazygit_leave()"
            --     nvim --server "$NVIM" --remote {{filename}}
            --     nvim --server "$NVIM" --remote-expr "v:lua.lazygit_goto({{line}})"
            -- Closing the float first puts focus back on the original window, so
            -- --remote edits the file there. The "q" makes lazygit quit, and the
            -- plugin's own on_exit then wipes the hidden terminal buffer.
            function _G.lazygit_leave()
                for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                    local buf = vim.api.nvim_win_get_buf(win)
                    if vim.bo[buf].filetype == "lazygit" then
                        vim.api.nvim_win_close(win, true)
                        vim.fn.chansend(vim.bo[buf].channel, "q")
                    end
                end
                return ""
            end

            function _G.lazygit_goto(line)
                line = math.min(math.max(tonumber(line) or 1, 1), vim.api.nvim_buf_line_count(0))
                vim.api.nvim_win_set_cursor(0, { line, 0 })
                vim.cmd("normal! zz")
                return ""
            end

            local group = vim.api.nvim_create_augroup("lazygit-center-float", { clear = true })

            vim.api.nvim_create_autocmd("FileType", {
                group = group,
                pattern = "lazygit",
                callback = function()
                    recenter(vim.api.nvim_get_current_win())
                end,
            })

            -- The plugin re-applies its own geometry 20ms after a resize; undo it after that.
            vim.api.nvim_create_autocmd("VimResized", {
                group = group,
                callback = function()
                    vim.defer_fn(function()
                        for _, win in ipairs(vim.api.nvim_list_wins()) do
                            if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "lazygit" then
                                recenter(win)
                            end
                        end
                    end, 60)
                end,
            })
        end,
    },
}
