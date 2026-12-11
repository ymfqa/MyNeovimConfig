-- optionally enable 24-bit colour
vim.opt.termguicolors = true
-- empty setup using defaults
require("nvim-tree").setup({
	--默认显示.gitignore的文件
	filters = { git_ignored = false },
	view = { width = 40 },
})
require("nvim-web-devicons").setup()
