return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status")

		-- Manual Macchiato color palette (except for #deadff)
		local colors = {
			blue = "#73daca", -- Macchiato Blue
			green = "#2d957f", -- Macchiato Green
			mauve = "#d5aee8", -- Macchiato Mauve
			peach = "#ff9e64", -- Macchiato Peach
			red = "#ea5c5a", -- Macchiato Red
			text = "#c3ccdc", -- Macchiato Text
			base = "#24273a", -- Macchiato Base
			surface0 = "#32344a", -- Macchiato Surface0
			mantle = "#1e2030", -- Macchiato Mantle
			crust = "#16161d", -- Macchiato Crust
			overlay0 = "#b5b8c2", -- Macchiato Overlay0
			deadff = "#deadff", -- The color you requested (#deadff)
		}

		local my_lualine_theme = {
			normal = {
				a = { bg = colors.deadff, fg = colors.base, gui = "bold" }, -- Apply #deadff here
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.mantle, fg = colors.text },
			},
			insert = {
				a = { bg = colors.green, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.mantle, fg = colors.text },
			},
			visual = {
				a = { bg = colors.mauve, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.mantle, fg = colors.text },
			},
			command = {
				a = { bg = colors.peach, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.mantle, fg = colors.text },
			},
			replace = {
				a = { bg = colors.red, fg = colors.base, gui = "bold" },
				b = { bg = colors.surface0, fg = colors.text },
				c = { bg = colors.mantle, fg = colors.text },
			},
			inactive = {
				a = { bg = colors.crust, fg = colors.overlay0, gui = "bold" },
				b = { bg = colors.crust, fg = colors.overlay0 },
				c = { bg = colors.crust, fg = colors.overlay0 },
			},
		}

		lualine.setup({
			options = {
				theme = my_lualine_theme,
				section_separators = "",
				component_separators = "",
			},
			sections = {
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.peach },
					},
					{ "encoding" },
					{ "fileformat" },
					{ "filetype" },
				},
			},
		})
	end,
}

-- return {
-- 	"nvim-lualine/lualine.nvim",
-- 	dependencies = { "nvim-tree/nvim-web-devicons" },
-- 	config = function()
-- 		require("lualine").setup({
-- 			options = {
-- 				theme = "gruvbox_dark",
-- 				icons_enabled = true,
-- 				component_separators = { left = "", right = "" },
-- 				section_separators = { left = "", right = "" },
-- 				globalstatus = true, -- single statusline for all windows (nvim 0.8+)
-- 			},
-- 			sections = {
-- 				lualine_a = { "mode" },
-- 				lualine_b = { "branch", "diff" },
-- 				lualine_c = { { "filename", path = 1 } },
-- 				lualine_x = { "diagnostics", "encoding", "filetype" },
-- 				lualine_y = { "progress" },
-- 				lualine_z = { "location" },
-- 			},
-- 		})
-- 	end,
-- }
