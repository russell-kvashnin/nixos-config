local dsp = hl.dsp
local function exec(key, command)
    hl.bind(key, dsp.exec_cmd(command))
end

exec("SUPER + Return", "wezterm")
hl.bind("SUPER + SHIFT + Q", dsp.window.close())
exec("SUPER + D", "tofi-drun --drun-launch=true")
exec("SUPER + SHIFT + D", 'sh -c "$(tofi-run)"')
hl.bind("SUPER + X", dsp.exit())
hl.bind("SUPER + F", dsp.window.fullscreen())
hl.bind("SUPER + Space", dsp.window.float({ action = "toggle" }))
exec("SUPER + CTRL + L", "playerctl pause && hyprlock")

for key, monitor in pairs({ period = "+1", comma = "-1" }) do
    hl.bind("SUPER + " .. key, dsp.focus({ monitor = monitor }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.move({ monitor = monitor }))
end
for key, direction in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
    hl.bind("SUPER + " .. key, dsp.focus({ direction = direction }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.move({ direction = direction }))
    hl.bind("SUPER + SHIFT + " .. direction, dsp.window.move({ direction = direction }))
end
for key, delta in pairs({ left = {-50, 0}, right = {50, 0}, up = {0, -50}, down = {0, 50} }) do
    hl.bind("SUPER + CTRL + " .. key, dsp.window.resize({ x = delta[1], y = delta[2], relative = true }))
end

local function bind_workspace(key, workspace)
    hl.bind("SUPER + " .. key, dsp.focus({ workspace = workspace }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.move({ workspace = workspace }))
end
for workspace = 1, 10 do
    bind_workspace(tostring(workspace % 10), workspace)
end
for i, key in ipairs({ "Insert", "Home", "Prior", "Delete", "End", "Next" }) do
    bind_workspace(key, i + 4)
end

exec("Print", "grim - | swappy -f -")
exec("SUPER + SHIFT + S", 'grim -g "$(slurp -d)" - | wl-copy')
exec("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
exec("XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
exec("XF86AudioLowerVolume", "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%-")
exec("XF86AudioRaiseVolume", "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+")
exec("XF86AudioPlay", "playerctl play-pause")
exec("XF86MonBrightnessDown", "brightnessctl set 5%-")
exec("XF86MonBrightnessUp", "brightnessctl set 5%+")
