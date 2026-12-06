vim.pack.add({
    "https://github.com/OXY2DEV/markview.nvim",
})

require("markview").setup({
    markdown = {
        headings = {
            enable = true,
            org_indent = false,
            shift_width = 0,

            heading_1 = {
                style = "icon",
                icon = "",
                hl = "@markup.heading.1.markdown",
            },
            heading_2 = {
                style = "icon",
                icon = "█",
                hl = "@markup.heading.2.markdown",
            },
            heading_3 = {
                style = "icon",
                icon = "██",
                hl = "@markup.heading.3.markdown",
            },
            heading_4 = {
                style = "icon",
                icon = "███",
                hl = "@markup.heading.4.markdown",
            },
            heading_5 = {
                style = "icon",
                icon = "████",
                hl = "@markup.heading.5.markdown",
            },
            heading_6 = {
                style = "icon",
                icon = "█████",
                hl = "@markup.heading.6.markdown",
            },
        },
        list_items = {
            enable = false,
            wrap = true,
            indent_size = function(buffer)
                if type(buffer) ~= "number" then
                    return vim.bo.shiftwidth or 4;
                end

                --- Use 'shiftwidth' value.
                return vim.bo[buffer].shiftwidth or 4;
            end,
            shift_width = 4,
            marker_minus = {
                text = "⚬",
                hl = "MarkviewListItemMinus",
                add_padding = true,
            },
        },
    },
})

-- Change the color for inline code block to match the same as in edit mode
vim.api.nvim_set_hl(0, "MarkviewInlineCode", {
    fg = "#8aa9f9",
    bg = "#454a70",
})

vim.api.nvim_set_hl(0, "@markup.heading.6.markdown", {
    fg = "#8aa9f9",
    bg = "#313244",
    bold = true,
})

vim.keymap.set("n", "<leader>mp", "<cmd>Markview toggle<cr>",
    { desc = "Toggle Markdown preview" }
)
