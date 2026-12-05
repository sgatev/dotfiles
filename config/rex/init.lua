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

-- Rename the current tab.
rex.bind("ctrl+cmd+r", "client.tab.rename")

-- Switch between the dark (Nord) and light (Foxberry) themes of
-- ~/.config/bin/theme. The script updates Neovim, fzf, bat and the rest, and
-- Rex is then put in the appearance mode the script recorded, so the two
-- can't drift apart. The palettes are set each time so that they live here
-- rather than only in the app's settings. Rex doesn't ship Foxberry, so import
-- ~/.local/share/foxberry/themes/ghostty/Foxberry once with Import Theme File.
local theme_script = os.getenv("HOME") .. "/.config/bin/theme"
rex.action({
  name = "theme_toggle",
  title = "Toggle Light/Dark Theme",
  keywords = "appearance color scheme nord foxberry",
  run = function()
    local r, err = rex.exec({ theme_script, "toggle" })
    if not r then error("theme: " .. err) end
    if not r.ok then error("theme: " .. r.stderr) end

    local current = rex.exec({ theme_script })
    local mode = current and current.stdout:gsub("%s+", "")
    if mode ~= "light" and mode ~= "dark" then
      error("theme: unexpected current theme " .. tostring(mode))
    end

    rex.client.queue("client.setting.themes.dark.palette", { value = "Nord" })
    rex.client.queue("client.setting.themes.light.palette", { value = "Foxberry" })
    rex.client.queue("client.appearance.switch_mode", { mode = mode })
  end,
})
rex.bind("ctrl+cmd+t", "theme_toggle")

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
