-- Apps

hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + N", hl.dsp.exec_cmd("pkill swaync; swaync &"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("pkill waybar; waybar &"))

-- Control

hl.bind("SUPER + S", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + Space", hl.dsp.window.float())
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + mouse:275", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/switch-ws.sh previous"))
hl.bind("SUPER + mouse:276", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/switch-ws.sh next"))

-- focus

hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))

-- Screenshots

hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f -'))

-- Brightness

hl.bind("SUPER + F1", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/brightness.sh - 10"))
hl.bind("SUPER + F2", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/brightness.sh + 10"))
hl.bind("SUPER + F3", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/blue-light.sh"))

-- Emoji & Kaomoji Picker

hl.bind("SUPER + Period", hl.dsp.exec_cmd("rofimoji --selector wofi --action copy --files emojis kaomoji"))

-- Wallpaper Selector

hl.bind("SUPER + W", hl.dsp.exec_cmd("/home/marcus/.config/hypr/scripts/wallpaper.sh"))
