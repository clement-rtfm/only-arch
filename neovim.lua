return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#FFFFFF", -- Default background
                base01 = "#999999", -- Lighter background (status bars)
                base02 = "#FFFFFF", -- Selection background
                base03 = "#999999", -- Comments, invisibles
                base04 = "#050608", -- Dark foreground
                base05 = "#273042", -- Default foreground
                base06 = "#273042", -- Light foreground
                base07 = "#050608", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#525254", -- Variables, errors, red
                base09 = "#7f7f83", -- Integers, constants, orange
                base0A = "#1782b0", -- Classes, types, yellow
                base0B = "#1889b9", -- Strings, green
                base0C = "#146d94", -- Support, regex, cyan
                base0D = "#5e5e5f", -- Functions, keywords, blue
                base0E = "#59595a", -- Keywords, storage, magenta
                base0F = "#35b6ee", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
