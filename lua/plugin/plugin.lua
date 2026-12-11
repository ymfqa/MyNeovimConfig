local plugins = {
	--主题
	"folke/tokyonight.nvim", -- tokyonight主题
	"lunarvim/synthwave84.nvim", --synthwave84主题
	"gbprod/nord.nvim", --nord主题
	"rose-pine/neovim", --rose主题
	"maxmx03/fluoromachine.nvim", --fluoromachine主题
	"JoosepAlviste/palenightfall.nvim", --palenightfall主题
	"olimorris/onedarkpro.nvim", --onedarkpro主题
	"catppuccin/nvim", --卡布奇诺主题
	--功能插件
	-- "smoka7/hop.nvim", -- 快速跳转词汇
	"nvim-lualine/lualine.nvim", -- 状态栏
	"nvim-tree/nvim-tree.lua", -- 文档树
	"nvim-tree/nvim-web-devicons", --文档树图标
	"alexghergh/nvim-tmux-navigation", --模拟tmux窗口移动
	"HiPhish/rainbow-delimiters.nvim", --彩虹括号
	"stevearc/dressing.nvim", --nvim-tree美化新建和重命名文件界面
	"lewis6991/gitsigns.nvim", -- 左则git提示
	"stevearc/conform.nvim", --格式化代码插件
	"max397574/colortils.nvim", --快速输入颜色
	"brenoprata10/nvim-highlight-colors", --给颜色值提供背景色
	"pteroctopus/faster.nvim", --大文件自动禁用lsp等东西
	"chrisgrieser/nvim-scissors", -- 新增代码片段
	"MagicDuck/grug-far.nvim", --关键词搜索插件
	"qvalentin/helm-ls.nvim", --helm插件，这群东西全是yaml真恶心啊
	{ src = "nvim-treesitter/nvim-treesitter" }, --语法高亮
	{ src = "akinsho/bufferline.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } }, --标签页
	--lsp三件套
	"williamboman/mason.nvim", --安装lsp/formatter服务
	"williamboman/mason-lspconfig.nvim", -- 这个相当于mason.nvim和lspconfig的桥梁
	"neovim/nvim-lspconfig", --配置lsp默认服务，新版本已经不需要它来直接配置lsp了
	--cmp三件套
	-- {
	-- 	"saghen/blink.cmp", -- 更新，但是我懒得配置了
	-- 	dependencies = { "rafamadriz/friendly-snippets" },
	-- },
	{
		src = "hrsh7th/nvim-cmp", --cmp自动补全
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
		},
	},
	{
		src = "L3MON4D3/LuaSnip", --代码片段,cmp默认补全的东西
		dependencies = { "rafamadriz/friendly-snippets" },
	},
	"saadparwaiz1/cmp_luasnip", --cmp和luasnip的桥梁
	"junegunn/fzf", -- fzf二进制本体
	{
		src = "ibhagwan/fzf-lua", --fzf文件搜索插件
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
	{
		src = "windwp/nvim-autopairs", --括号自动补全
	},
	{
		src = "nvimdev/dashboard-nvim", --开始页
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
	"folke/which-key.nvim", --查看快捷键
	{
		src = "folke/noice.nvim", --通知插件,兼顾命令行美化
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
	},
	{
		src = "MeanderingProgrammer/render-markdown.nvim", --md预览
		dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.nvim" },
	},
	{
		src = "lukas-reineke/indent-blankline.nvim", --缩进线美化插件
		main = "ibl",
	},
	{
		src = "kdheepak/lazygit.nvim", --lazygit支持
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
	},
	{
		src = "kevinhwang91/nvim-ufo", --折叠代码插件
		dependencies = {
			"kevinhwang91/promise-async",
		},
	},
	{
		src = "stevearc/aerial.nvim", --代码大纲插件
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
	},
}
local pack_plugins = {}
-- 插件开头加上github
local function gh(x)
	return "https://github.com/" .. x
end
local depend_map = {}
local depend_list = {}
-- 遍历插件列表
for _, value in ipairs(plugins) do
	-- string的直接安装
	if type(value) == "string" then
		table.insert(pack_plugins, gh(value))
	-- table的解析开再安装
	elseif type(value) == "table" then
		local tmp_list = { src = gh(value["src"]) }
		-- 处理依赖
		if value["dependencies"] ~= nil then
			tmp_list["dependencies"] = {}
			-- 给依赖插到插件里面
			for _, dep in ipairs(value["dependencies"]) do
				table.insert(tmp_list["dependencies"], { src = gh(dep) })
				-- 现在不能自动安装依赖，加到一个list里面，后面手动安装
				if depend_map[dep] == nil then
					depend_map[dep] = dep
					table.insert(depend_list, gh(dep))
				end
			end
		end
		-- 插到标准的插件列表里面
		table.insert(pack_plugins, tmp_list)
	end
end
-- 依赖插到插件列表前面
for _, value in pairs(depend_list) do
	table.insert(pack_plugins, 1, value)
end
vim.pack.add(pack_plugins)
