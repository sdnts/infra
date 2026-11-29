vim.pack.add({ { src = "https://github.com/stevearc/resession.nvim", version = "stable" } })
local resession = require("resession")
resession.setup()

vim.keymap.set(
	"n",
	"<Leader>Sl",
	function() resession.load(vim.fn.getcwd(), { dir = "dirsession", silence_errors = true }) end,
	{ desc = "Load directory session" }
)

-- Save session before leaving
vim.api.nvim_create_autocmd("VimLeavePre", {
	callback = function()
		if vim.fn.argc() > 0 then return end
		resession.save(vim.fn.getcwd(), { dir = "dirsession", notify = false })
	end,
})

-- Reopen last saved session, if it exists. Fall back to mini.starter if one does not exist.
vim.api.nvim_create_autocmd("VimEnter", {
	nested = true,
	callback = function()
		-- If `nvim` is opened with an argument (like a specific file to open), skip restoration. This is useful when `jj` /
		-- `git` open up nvim with the temporary commit message file.
		if vim.fn.argc() > 0 then return end

		-- Try loading a session
		resession.load(vim.fn.getcwd(), { dir = "dirsession", silence_errors = true })

		-- If load succeeded (aka we're in a session), nothing needs to be done. Otherwise, open mini.starter.
		if not resession.get_current() then require("mini.starter").open() end
	end,
})
