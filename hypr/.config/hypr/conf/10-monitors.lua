-- Monitores

hl.monitor({
    output = "DP-1",
    mode = "2560x1440@180",
    scale = 1,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@100",
    scale = 1,
})

hl.monitor({
    output = "DP-2",
    mode = "1920x1080@60",
    scale = 1,
})

-- Monitor Principal Gigabyte QuadHD (DP-1)
-- Monitor Secundário Husky Office (HDMI-A-1)
-- Terceira Tela Televisão LG (DP-2)

hl.workspace_rule({
    workspace = "1",
    monitor = "DP-1",
    default = true,
})

for i = 2, 5 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = "DP-1",
        persistent = true,
    })
end

hl.workspace_rule({
    workspace = "6",
    monitor = "HDMI-A-1",
    default = true,
    persistent = true,
})

for i = 7, 8 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = "HDMI-A-1",
        persistent = true,
    })
end

hl.workspace_rule({
    workspace = "9",
    monitor = "DP-2",
    persistent = true,
    default = true,
})

hl.workspace_rule({
    workspace = "10",
    monitor = "DP-2",
    persistent = true,
})



