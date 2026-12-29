-- Rex config: replaces the Ghostty and tmux configs.
-- Karabiner swaps Cmd and Ctrl in Rex, so keys here are what Rex receives:
-- ctrl+b is physical Cmd+B, and Rex's cmd defaults are on physical Ctrl.
-- Check with `rex config check`, apply with `rex config reload` (or ctrl+b r).

-- tmux prefix ----------------------------------------------------------------

local function prefix(key, action, args)
  rex.bind("ctrl+b>" .. key, action, args)
end

-- Press the prefix twice to send it to the terminal (Neovim, tmux inside Rex).
prefix("ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- From .tmux.conf
prefix("r", "client.config.reload")
prefix("h", "pane.focus", { direction = "left" })
prefix("j", "pane.focus", { direction = "down" })
prefix("k", "pane.focus", { direction = "up" })
prefix("l", "pane.focus", { direction = "right" })
prefix("shift+5", "pane.split", { direction = "right" }) -- %
-- " uses the physical key: ' is a dead key on the US International layout.
prefix("shift+[Quote]", "pane.split", { direction = "down" })

-- tmux defaults
prefix("c", "client.tab.new")
prefix("n", "client.tab.next")
prefix("p", "client.tab.previous")
for i = 1, 9 do
  prefix(tostring(i), "client.tab.goto", { index = i })
end
prefix(",", "client.tab.rename")
prefix("shift+7", "client.tab.close") -- &
prefix("z", "pane.zoom")
prefix("x", "pane.close")
prefix("o", "pane.focus_next")
prefix(";", "pane.focus_previous")
prefix("shift+1", "pane.move_to_new_tab") -- ! (break-pane)
prefix("[", "pane.copy_mode.enter")
prefix("]", "pane.paste")
prefix("s", "session.switch")
prefix("shift+4", "session.rename") -- $
prefix("shift+9", "session.previous") -- (
prefix("shift+0", "session.next") -- )
prefix("shift+/", "client.key_hints.show") -- ?
prefix("shift+;", "client.palette.toggle") -- :

-- Resize mode ----------------------------------------------------------------

prefix("shift+r", "client.mode.enter", { name = "resize" })
rex.mode("resize", { exclusive = true })

local directions = { h = "left", j = "down", k = "up", l = "right" }
for key, direction in pairs(directions) do
  rex.bind("resize/" .. key, "pane.resize", { direction = direction, amount = 5 })
  rex.bind("resize/shift+" .. key, "pane.resize", { direction = direction, amount = 15 })
end
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")

-- Appearance -----------------------------------------------------------------

-- Look and feel are app settings, not init.lua fields. Run this once from the
-- command palette to apply the Ghostty look (and tmux's top bar).
rex.action{
  name  = "dotfiles_appearance",
  title = "Apply Dotfiles Appearance",
  run   = function(ctx, args)
    local home = os.getenv("HOME")
    rex.client.queue("client.theme.import", { path = home .. "/.config/rex/themes/gruvbox-mat" })
    rex.client.queue("client.setting.terminal.typography.font", { value = "JetBrainsMono Nerd Font Mono" })
    rex.client.queue("client.setting.terminal.cursor.blink", { value = "normal" })
    rex.client.queue("client.setting.terminal.keyboard.sequence_hints", { value = true })
    rex.client.queue("client.setting.interface.toolbar.layout", { value = "above" })
  end,
}
