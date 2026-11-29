-- Move focus within Rex panes. If `nvim` is running, move focus within Neovim instead.
rex.action({
	name = "process_aware_pane_focus",
	title = "Focus Pane (Process-aware)",
	args = {
		type = "object",
		properties = {
			direction = { type = "string", enum = { "up", "down", "left", "right" } },
		},
	},
	run = function(ctx, args)
		local process, err = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
		if not process then error(err, 0) end

		if process.foreground and process.foreground.name == "nvim" then
			rex.client.queue("pane.send_key", { key = "ctrl+w" })
			rex.client.queue("pane.send_key", { key = args.direction })
		else
			rex.client.queue("pane.focus", { direction = args.direction, wrap = false })
		end
	end,
})

-- Split the active Rex pane. If `nvim` is running, split the Neovim pane instead.
rex.action({
	name = "process_aware_pane_split",
	title = "Split Pane (Process-aware)",
	args = {
		type = "object",
		properties = {
			direction = { type = "string", enum = { "down", "right" } },
		},
	},
	run = function(ctx, args)
		local process, err = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
		if not process then error(err, 0) end

		if process.foreground and process.foreground.name == "nvim" then
			rex.client.queue("pane.send_key", { key = "ctrl+w" })
			rex.client.queue("pane.send_key", { key = args.direction == "right" and "v" or "s" })
		else
			rex.client.queue("pane.split", { direction = args.direction })
		end
	end,
})

-- Close the active Rex pane. If `nvim` is running, close the Neovim pane instead.
rex.action({
	name = "process_aware_pane_close",
	title = "Close Pane (Process-aware)",
	run = function(ctx)
		local process, err = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
		if not process then error(err, 0) end

		if process.foreground and process.foreground.name == "nvim" then
			rex.client.queue("pane.send_key", { key = "ctrl+w" })
			rex.client.queue("pane.send_key", { key = "c" })
		else
			rex.client.queue("pane.close")
		end
	end,
})
