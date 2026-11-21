-- Highlights confusing characters (look-alikes and invisible ones)

-- Extra look-alike characters, in the plugin's data.lua format:
-- { utf-8 bytes, look-alike bytes, codepoint, look-alike codepoint }
-- (added to the plugin's table from here, so the plugin's clone stays unmodified and lazy can update it)
local extra_ambiguous = {
    { { 226, 128, 148 }, { 45 }, 8212, 45 }, -- '—' (Em dash U+2014) looks like '-' (hyphen)
    { { 226, 128, 149 }, { 45 }, 8213, 45 }, -- '―' (Horizontal bar U+2015) looks like '-' (hyphen)
    { { 226, 128, 156 }, { 34 }, 8220, 34 }, -- '"' (Left double quote U+201C) looks like '"'
    { { 226, 128, 157 }, { 34 }, 8221, 34 }, -- '"' (Right double quote U+201D) looks like '"'
    { { 226, 128, 166 }, { 46 }, 8230, 46 }, -- '…' (Ellipsis U+2026) looks like '.'
}

return {
    "racakenon/vscode-unicode-highlight.nvim",
    -- Load right after the first screen is drawn (loading its data costs ~13 ms).
    -- On setup it scans the current buffer; other buffers are scanned on BufEnter.
    event = "VeryLazy",
    opts = {
        debounce_ms = 100, -- Rescan at most every 100 ms while typing (default 35; each scan covers the whole buffer)
        highlight_ambiguous = true, -- Highlight ambiguous homoglyph characters
        highlight_invisible = true, -- Highlight non-printable / zero-width characters
        ambiguous_hl = "DiagnosticWarn", -- Highlight group for ambiguous characters
        invisible_hl = "DiagnosticError", -- Highlight group for invisible characters
        auto_enable = true, -- Automatically enable on buffer load
    },
    main = "init",
    config = function(_, opts)
        -- setup() rebuilds its patterns from the plugin's data table, so extend it first
        -- (skipping characters the plugin already lists, in case upstream adds them)
        local ambiguous = require("data").ambiguous
        local known = {}
        for _, item in ipairs(ambiguous) do
            known[item[3]] = true
        end
        for _, item in ipairs(extra_ambiguous) do
            if not known[item[3]] then
                table.insert(ambiguous, item)
            end
        end

        require("init").setup(opts)

        -- Jump to next confusing character using plugin's diagnostic namespace
        vim.keymap.set("n", "<leader>nc", function()
            local ns_diag = vim.api.nvim_create_namespace("unicode_highlight_diag")
            local diagnostics = vim.diagnostic.get(0, { namespace = ns_diag })

            if #diagnostics == 0 then
                vim.notify("No confusing characters found.", vim.log.levels.INFO)
                return
            end

            -- Jump to next diagnostic in unicode-highlight namespace
            vim.diagnostic.jump({ count = 1, namespace = ns_diag, wrap = true })
        end, { desc = "[n]ext [c]onfusing character" })
    end,
}
