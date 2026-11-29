-- Neovim is installed via Nix. Nix installs a "wrapped" binary in `/etc/profiles/per-user/sdnts/bin/nvim` that injects
-- a `--cmd` flag before running the real `nvim` (the "unwrapped" one). So we must specify the `--cmd` flag here so Rex
-- trusts it
rex.set("resume.trust.nvim", {
	command = { { "neovim", "nvim" } },
	flags = {
		["--cmd"] = { "drop", values = 1 }, -- Drop `--cmd` to avoid duplicating it when Nix autoinjects it again
	},
	detect = true,
})
rex.set("resume.trust.nvim_with_file", {
	command = { { "neovim", "nvim" }, rex.match.any },
	flags = {
		["--cmd"] = { "drop", values = 1 }, -- Drop `--cmd` to avoid duplicating it when Nix autoinjects it again
	},
	detect = true,
})

rex.set("resume.trust.pnpm", {
	command = { "pnpm", "run", "dev" },
	flags = {},
	detect = true,
})

rex.set("resume.trust.journalctl", {
	command = { "journalctl" },
	flags = {
		["-f"] = "keep",
		["-x"] = "keep",
		["-e"] = "keep",
		["-u"] = { "keep", values = 1 },
		["-xeu"] = { "keep", values = 1 },
		["-fu"] = { "keep", values = 1 },
	},
	detect = true,
})

rex.set("resume.trust.rex_forward", {
	command = { "rex", "forward", "ssh-agent" },
	flags = {
		["-S"] = { "keep", values = 1 },
		["--session"] = { "keep", values = 1 },
	},
	detect = true,
})
