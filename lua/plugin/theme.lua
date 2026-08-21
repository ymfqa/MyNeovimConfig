local options = {
	"nord",
	"tokyonight",
	"tokyonight-night",
	"synthwave84",
	"rose-pine",
	"rose-pine-moon",
	"fluoromachine",
	"palenightfall",
	"onedark",
	"vaporwave",
	"catppuccin-latte",
	"catppuccin-frappe",
	"catppuccin-macchiato",
	"catppuccin-mocha",
}

local M = {}

local function change_theme(theme)
	-- 持久化存储
	local config = require("basic.config")
	config.data["theme"] = theme
	config.write_config()
	vim.cmd("colorscheme " .. theme)
end

function M.choose_theme()
	vim.ui.select(options, {
		prompt = "主题/Theme:",
		format_item = function(item)
			return item
		end,
	}, change_theme)
end
-- 读取并使用主题
vim.cmd("colorscheme " .. require("basic.config").data["theme"])
return M
