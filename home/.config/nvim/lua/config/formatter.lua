vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	formatters_by_ft = {
		astro = { "oxfmt" },
		go = { "gofmt" },
		lua = { "stylua" },
		markdown = { "oxfmt" },
		nix = { "nixfmt" },
		ruby = { "rubocop" },
		terraform = { "terraform_fmt" },
		toml = { "taplo" },
		vue = { "oxfmt" },
		zig = { "zigfmt" },
	},
	format_on_save = {
		timeout_ms = 2000,
		lsp_format = "fallback",
	},
	formatters = {
		stylua = {
			append_args = { "--collapse-simple-statement", "Always" },
		},
		oxfmt = function() require("conform.util").from_node_modules("oxfmt") end,
	},
})

vim.api.nvim_create_user_command(
	"Format",
	function() require("conform").format({ async = false, lsp_fallback = true }) end,
	{}
)
