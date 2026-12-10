require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "black" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		html = { "prettier" },
		htmldjango = { "prettier" },
		vue = { "prettier" },
		javascriptreact = { "prettier" },
		typescriptreact = { "prettier" },
		yaml = { "yamlfmt" },
		dart = { "dart_format" },
		java = { "clang-format" },
		cpp = { "clang-format" },
		c = { "clang-format" },
		cs = { "clang-format" },
		json = { "fixjson" },
		jsonc = { "fixjson" },
		rust = { "rustfmt" },
		xml = { "xmlformatter" },
		go = { "gofumpt" },
		qml = { "qmlformat" },
		kdl = { "kdlfmt" },
		sh = { "shfmt" },
		toml = { "taplo" },
		sql = { "sql_formatter" },
	},
	-- format_on_save = {
	-- 	timeout_ms = 3000,
	-- },
	-- stop_after_first = true,
})

-- 缩进2个空格的,改成4个
require("conform").formatters.prettier = {
	prepend_args = {
		"--tab-width",
		"4",
	},
}
require("conform").formatters.yamlfmt = {
	prepend_args = {
		"-formatter",
		"indent=4",
	},
}
require("conform").formatters["clang-format"] = {
	prepend_args = {
		"--style",
		"{BasedOnStyle: Google , IndentWidth: 4}",
	},
}
require("conform").formatters["sql_formatter"] = {
	prepend_args = {
		"--config",
		'{"keywordCase": "upper","tabWidth": 4}',
	},
}
