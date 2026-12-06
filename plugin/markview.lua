vim.pack.add({
    "https://github.com/OXY2DEV/markview.nvim",
})

require("markview").setup({
    markdown = {
        headings = {
            org_indent = false,
            shift_width = 0
        },
        list_items = {
            indent_size = 0,
            shift_width = 0,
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

vim.keymap.set("n", "<leader>mp", "<cmd>Markview toggle<cr>",
    { desc = "Toggle Markdown preview" }
)
