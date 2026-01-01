return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "macchiato",
			transparent_background = true,
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}

-- return {
-- 	"morhetz/gruvbox",
-- 	lazy = false,
-- 	priority = 1000,
-- 	config = function()
-- 		vim.o.termguicolors = true
-- 		vim.o.background = "dark"
-- 		vim.cmd("colorscheme gruvbox")
-- end,
--
-- return {
-- 	{
-- 		"ellisonleao/gruvbox.nvim",
-- 		lazy = false,
-- 		priority = 1000,
-- 		opts = {
-- 			contrast = "hard", -- ✅ darkest (hard) variant
-- 			transparent_mode = false, -- optional
-- 		},
-- 		config = function(_, opts)
-- 			vim.o.termguicolors = true
-- 			vim.o.background = "dark"
-- 			require("gruvbox").setup(opts) -- must be before colorscheme
-- 			vim.cmd("colorscheme gruvbox")
-- 		end,
-- 	},
-- }
