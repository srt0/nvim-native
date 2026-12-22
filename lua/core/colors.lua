vim.pack.add({
  { src = 'https://github.com/AlexvZyl/nordic.nvim' },
  {
    src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})

require('nordic').setup({
    -- Enable bold keywords.
    bold_keywords = false,
    -- Enable italic comments.
    italic_comments = false,
    -- Enable editor background transparency.
    transparent = {
        -- Enable transparent background.
        bg = true,
        -- Enable transparent background for floating windows.
        float = false,
    },
})

-- vim.cmd.colorscheme('nordic')

require("rose-pine").setup({
  variant = "auto", -- auto, main, moon, or dawn
  dark_variant = "main", -- main, moon, or dawn
  dim_inactive_windows = false,
  extend_background_behind_borders = true,

  enable = {
    terminal = true,
    legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
    migrations = true, -- Handle deprecated options automatically
  },

  styles = {
    bold = false,
    italic = false,
    transparency = true,
  },
})

-- vim.cmd("colorscheme rose-pine")
-- vim.cmd("colorscheme rose-pine-main")
vim.cmd("colorscheme rose-pine-moon")
-- vim.cmd("colorscheme rose-pine-dawn")
