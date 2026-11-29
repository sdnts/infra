-- Sessions --
rex.bind("cmd+s", "client.mode.enter", { name = "session", once = true })
rex.bind("session/cmd+s", "session.switch")
rex.bind("session/cmd+n", "session.new")
rex.bind("session/cmd+r", "session.rename")

-- Tabs --
rex.bind("cmd+r", "client.tab.rename")

rex.bind("cmd+]", "client.tab.next")
rex.bind("cmd+[", "client.tab.previous")

-- Panes --
rex.bind("cmd+\\", "process_aware_pane_split", { direction = "right" })
rex.bind("cmd+-", "process_aware_pane_split", { direction = "down" })

rex.bind("cmd+up", "process_aware_pane_focus", { direction = "up" })
rex.bind("cmd+down", "process_aware_pane_focus", { direction = "down" })
rex.bind("cmd+left", "process_aware_pane_focus", { direction = "left" })
rex.bind("cmd+right", "process_aware_pane_focus", { direction = "right" })

rex.bind("cmd+shift+up", "pane.move.up")
rex.bind("cmd+shift+down", "pane.move.down")
rex.bind("cmd+shift+left", "pane.move.left")
rex.bind("cmd+shift+right", "pane.move.right")

rex.bind("cmd+k", "pane.go_to")
rex.bind("cmd+z", "pane.zoom")
rex.bind("cmd+w", "process_aware_pane_close")

rex.bind("cmd+enter", "pane.split.auto")
rex.bind("cmd+alt+enter", "pane.new_floating")
rex.bind("cmd+shift+enter", "pane.float")
rex.bind("cmd+shift+m", "pane.minimize_floating")

-- Misc --

rex.unbind("cmd+p") -- Unbound to allow Neovim to use it to open the file browser instead
rex.unbind("cmd+.") -- Unbound to allow Neovim to use it to show code actions
