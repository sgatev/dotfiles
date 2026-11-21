-- Focus the pane to the left.
rex.bind("ctrl+l", "pane.focus.left")
rex.bind("ctrl+left", "pane.focus.left")

-- Focus the pane to the right.
rex.bind("ctrl+h", "pane.focus.right")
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
