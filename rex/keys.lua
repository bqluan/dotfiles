-- Open a new floating pane
rex.bind("alt+cmd+f", "pane.new_floating")

-- Focus an adjacent pane.
rex.bind("alt+cmd+h", "pane.focus.left")
rex.bind("alt+cmd+j", "pane.focus.down")
rex.bind("alt+cmd+k", "pane.focus.up")
rex.bind("alt+cmd+l", "pane.focus.right")

-- Move the current pane.
rex.bind("shift+cmd+h", "pane.move.left")
rex.bind("shift+cmd+j", "pane.move.down")
rex.bind("shift+cmd+k", "pane.move.up")
rex.bind("shift+cmd+l", "pane.move.right")

-- Scale the focused floating pane.
rex.bind("alt+cmd+=", "scale_floating_pane", { grow = true })
rex.bind("alt+cmd+-", "scale_floating_pane", { grow = false })
