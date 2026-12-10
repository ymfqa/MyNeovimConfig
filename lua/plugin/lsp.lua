-- 启动mason
require("mason").setup({
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})
require("mason-lspconfig").setup({
	automatic_enable = false,
})
local lsp_list = {
	"lua_ls",
	"basedpyright",
	"cssls",
	"clangd",
	"rust_analyzer",
	"jdtls",
	"html",
	"omnisharp",
	"tailwindcss",
	"gopls",
	"docker_language_server",
	"vue_ls",
	"vtsls",
	"dartls",
	"qmlls",
	"yamlls",
	"somesass_ls",
	"helm_ls",
	"bashls",
	"taplo",
	"jsonls",
	"sqls",
}
-- 检查必要的lsp和formatter安装了没有,没安装就安上
local ensure_list = {
	--语言服务器
	"lua-language-server",
	"basedpyright",
	"css-lsp",
	"clangd",
	"rust-analyzer",
	"jdtls",
	"html-lsp",
	"omnisharp",
	"tailwindcss-language-server",
	"gopls",
	"docker-language-server",
	"vue-language-server",
	"vtsls",
	"some-sass-language-server",
	"yaml-language-server",
	"qmlls",
	"helm-ls",
	"bash-language-server",
	"taplo",
	"json-lsp",
	"sqls",
	--格式化程序
	"black",
	"stylua",
	"prettier",
	-- "rustfmt",
	"fixjson",
	"xmlformatter",
	"yamlfmt",
	"gofumpt",
	"clang-format",
	"shfmt",
	"sql-formatter",
}
local function install()
	local mr = require("mason-registry")
	-- local mason_list = mr.get_all_package_specs()
	for _, v in pairs(ensure_list) do
		if not (mr.get_package(v):is_installed() or mr.get_package(v):is_installing()) then
			vim.cmd("MasonInstall " .. v)
		end
	end
	mr = nil
end
-- 可选择自动安装还是手动安装
if require("basic.config").data["lsp_install"] then
	install()
end
--给所有项目设置.git为根
-- vim.lsp.config("*", {
-- 	root_markers = { ".git" },
-- })
--给lua vim相关api配上
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				library = {
					vim.env.VIMRUNTIME,
				},
			},
		},
	},
})
-- 对vue进行详细配置,sb vue的lsp,不配用不了
vim.lsp.config("vtsls", {
	settings = {
		vtsls = {
			tsserver = {
				globalPlugins = {
					{
						name = "@vue/typescript-plugin",
						location = vim.fn.stdpath("data")
							.. "/mason/packages/vue-language-server/node_modules/@vue/language-server/node_modules/@vue/typescript-plugin",
						languages = { "vue" },
						configNamespace = "typescript",
					},
				},
			},
		},
	},
	filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
})
--flutter和dart配置
vim.lsp.config("dartls", {
	cmd = { "dart", "language-server", "--protocol=lsp" }, -- Dart SDK 提供的 LSP
	init_options = {
		closingLabels = true, -- 显示闭合标签
		flutterOutline = true, -- 启用 Flutter 大纲
		onlyAnalyzeProjectsWithOpenFiles = false,
	},
	filetypes = { "dart" },
})
--给django配上
vim.lsp.config("html", {
	filetypes = { "html", "htmldjango", "htm" },
})
--qml配置上导入路径
vim.lsp.config("qmlls", {
	cmd = { "qmlls", "-I", "/usr/lib/qt6/qml" },
})
--basedpyright配置不要管太多
vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				-- 完全禁用该诊断
				diagnosticSeverityOverrides = {
					-- 忽略不使用返回值
					reportUnusedCallResult = "none",
					-- 忽略any
					reportAny = "none",
					-- 忽略未知类型
					reportUnknownParameterType = "none",
					reportUnknownVariableType = "none",
					-- 忽略没有类型注释
					reportMissingParameterType = "none",
					-- 忽略相对导入错误
					reportImplicitRelativeImport = "none",
					-- 泛型错误降级成警告
					reportMissingTypeArgument = "warning",
				},
				useLibraryCodeForTypes = true,
			},
		},
	},
	root_markers = { ".git", ".venv" },
})
--java
vim.lsp.config("jdtls", {
	cmd = {
		vim.fn.expand("~/.local/share/nvim/mason/packages/jdtls/bin/jdtls"),
		"--jvm-arg=-javaagent:" .. vim.fn.expand("~/.local/share/nvim/mason/packages/jdtls/lombok.jar"),
	},
	root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" },
	filetypes = { "java" },
})
-- go-zero框架的配置
vim.lsp.config("gopls", {
	settings = {
		gopls = {
			analyses = { unusedparams = true },
			staticcheck = true,
		},
	},
})
-- 配一下k8s
vim.lsp.config("yamlls", {
	cmd = function(dispatchers, config)
		local cmd = "yaml-language-server"
		if (config or {}).root_dir then
			local local_cmd = vim.fs.joinpath(config.root_dir, "node_modules/.bin", cmd)
			if vim.fn.executable(local_cmd) == 1 then
				cmd = local_cmd
			end
		end
		return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
	end,
	filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
	root_markers = { ".git" },
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = true
	end,
	settings = {
		yaml = {
			format = { enable = true },
			schemas = {
				kubernetes = "k8s-*.yaml",
			},
		},
	},
})
-- 配一下docker
vim.lsp.config("docker_language_server", {
	cmd = { "docker-language-server", "start", "--stdio" },
	filetypes = { "dockerfile", "yaml.docker-compose" },
	get_language_id = function(_, ftype)
		if ftype == "yaml.docker-compose" or ftype:lower():find("ya?ml") then
			return "dockercompose"
		else
			return ftype
		end
	end,
	root_markers = {
		"Dockerfile",
		"docker-compose.yaml",
		"docker-compose.yml",
		"compose.yaml",
		"compose.yml",
		"docker-bake.json",
		"docker-bake.hcl",
		"docker-bake.override.json",
		"docker-bake.override.hcl",
	},
})
-- 配一下helm
vim.lsp.config("helm_ls", {
	settings = {
		["helm-ls"] = {
			yamlls = {
				path = "yaml-language-server",
			},
		},
	},
})
-- sqls对应本项目的连接
vim.lsp.config("sqls", {
	root_markers = { ".git", "config.yml" },
	cmd = { "sqls", "-config", "./config.yml" },
})

--启动所有的lsp
vim.lsp.enable(lsp_list)
