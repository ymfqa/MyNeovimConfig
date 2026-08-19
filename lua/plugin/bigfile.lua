require("faster").setup({
	behaviours = {
		bigfile = {
			filesize = 1,
		},
	},
	features = {
		-- Neovim filetype plugin
		-- https://neovim.io/doc/user/filetype.html
		filetype = {
			on = false,
			defer = true,
		},
		-- Indent Blankline
		-- https://github.com/lukas-reineke/indent-blankline.nvim
		indent_blankline = {
			on = false,
			defer = false,
		},
		-- Neovim LSP
		-- https://neovim.io/doc/user/lsp.html
		lsp = {
			on = false,
			defer = false,
		},
		-- Lualine
		-- https://github.com/nvim-lualine/lualine.nvim
		lualine = {
			on = true,
			defer = false,
		},
		-- Neovim syntax
		-- https://neovim.io/doc/user/syntax.html
		syntax = {
			on = false,
			defer = true,
		},
		-- Neovim treesitter
		-- https://neovim.io/doc/user/treesitter.html
		treesitter = {
			on = false,
			defer = false,
		},
		-- Neovim options that affect speed when big file is opened:
		-- swapfile, foldmethod, undolevels, undoreload, list
		vimopts = {
			on = false,
			defer = false,
		},
	},
})
