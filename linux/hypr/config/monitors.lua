-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = "MONITOR1",
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })
hl.monitor({
    output    = MONITOR1,
    mode      = "highrr",
    position  = "0x0",
    scale     = "auto",
    supports_hdr = -1,
})

hl.monitor({
    output    = MONITOR2,
    mode      = "1920x1080@144",
    position  = "1920x0",
    scale     = "auto",
    supports_hdr = -1,
    disabled = true,
})

hl.monitor({
    output = MONITOR_STREAM,
    mode = "2560x1440",
    position = "auto",
    scale = "1",
})
