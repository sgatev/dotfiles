-- Split the pane, opening the new one to the left.
rex.bind("ctrl+cmd+h", "pane.split", { direction = "left" })
rex.bind("ctrl+cmd+left", "pane.split", { direction = "left" })

-- Split the pane, opening the new one to the right.
rex.bind("ctrl+cmd+l", "pane.split", { direction = "right" })
rex.bind("ctrl+cmd+right", "pane.split", { direction = "right" })

-- Split the pane, opening the new one above.
rex.bind("ctrl+cmd+k", "pane.split", { direction = "up" })
rex.bind("ctrl+cmd+up", "pane.split", { direction = "up" })

-- Split the pane, opening the new one below.
rex.bind("ctrl+cmd+j", "pane.split", { direction = "down" })
rex.bind("ctrl+cmd+down", "pane.split", { direction = "down" })

-- Zoom the pane to fill its window, or restore it if it is already zoomed.
rex.bind("ctrl+cmd+enter", "pane.zoom")

-- Focus the pane to the left.
rex.bind("ctrl+h", "pane.focus.left")
rex.bind("ctrl+left", "pane.focus.left")

-- Focus the pane to the right.
rex.bind("ctrl+l", "pane.focus.right")
rex.bind("ctrl+right", "pane.focus.right")

-- Focus the pane above.
rex.bind("ctrl+k", "pane.focus.up")
rex.bind("ctrl+up", "pane.focus.up")

-- Focus the pane below.
rex.bind("ctrl+j", "pane.focus.down")
rex.bind("ctrl+down", "pane.focus.down")

-- ctrl+l moves focus, so send it to the terminal (clear screen) via ctrl+s then l.
-- Both forms work, whether or not ctrl is still held for the second key.
rex.bind("ctrl+s>l", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+s>ctrl+l", "pane.send_key", { key = "ctrl+l" })
