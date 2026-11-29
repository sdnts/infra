return {
	cmd = { "pfm-language-server", "--stdio" },
	filetypes = { "mdsvex" },
	root_markers = { "pnpm-lock.yaml", "package.json", ".git" },
	get_language_id = function() return "pfm" end,
	before_init = function(params, config)
		params.initializationOptions = {
			typescript = {
				tsdk = vim.fs.joinpath(config.root_dir, "node_modules/typescript/lib"),
			},
		}
	end,
}
