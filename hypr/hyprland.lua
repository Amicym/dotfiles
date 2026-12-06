------------------
---- МОНИТОРЫ ----
------------------

hl.monitor({
    output   = "",
    mode     = "highress",
    position = "auto",
    scale    = auto,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "highress",
    position = "auto",
    scale    = 1,
    mirror   = "eDP-1",
})

-- hl.monitor({
--     output   = "HDMI-A-1",
--     mode     = "3840x2160@60",
--     position = "auto",
--     scale    = 2.5,
--     mirror   = "eDP-1",
-- })

-----------------
-- Константы  --
-----------------

local mainMod     = "SUPER"
local terminal    = "kitty"
local fileManager = "env QT_QPA_PLATFORMTHEME=kde dolphin"
local menu        = "noctalia msg panel-toggle launcher"
local browser     = "firefox"

-- Тачпад выключен по умолчанию (раньше это делал exec-once с hyprctl keyword)
local touchpad = "bltp7840:00-347d:7840-touchpad"
hl.device({ name = touchpad, enabled = false })

--------------
-- Хоткеи   --
--------------

-- Микрофон
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SOURCE@ toggle && paplay ~/Music/mic.wav"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_SINK@ toggle"))

-- Базовые
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + S", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))

--Scripts
-- hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("/home/arch/OOP/fishing/.venv/bin/python /home/arch/OOP/fishing/main.py"))

-- Приложения
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("Telegram"))

-- Снимок экрана
--hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('hyprshot -z -m region --clipboard-only'))

-- Буфер обмена
--hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

-- Показать/скрыть waybar
--hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))

-- Тачпад
hl.bind(mainMod .. " + G",
    hl.dsp.exec_cmd([[hyprctl eval 'hl.device({ name = "]] .. touchpad .. [[", enabled = true })']]))
hl.bind(mainMod .. " + SHIFT + G",
    hl.dsp.exec_cmd([[hyprctl eval 'hl.device({ name = "]] .. touchpad .. [[", enabled = false })']]))

-- Перемещение и изменение размера окон мышью
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Полный экран (1 = maximize, 0 = настоящий fullscreen)
hl.bind(mainMod .. " + X",         hl.dsp.window.fullscreen({ mode = "maximized",  action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Перемещение фокуса
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Перемещение окна
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Закрепить окно на всех рабочих столах и вывести на передний план
hl.bind("SUPER + Y", hl.dsp.window.pin())

-- ALT + TAB
hl.bind("ALT + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Рабочие столы: переключение и перенос окна (без перехода за ним)
for i = 1, 7 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i, follow = false }))
end

--------------
-- Автозапуск --
--------------

hl.on("hyprland.start", function()
    -- Лок
    --hl.exec_cmd("hyprlock")

    -- Happ
    hl.exec_cmd("Happ")

    -- Обои
    --hl.exec_cmd("hyprpaper")

    -- Простой (лок по таймеру)
    --hl.exec_cmd("hypridle")


    -- Буфер обмена (сначала очистка, потом наблюдатели)
    hl.exec_cmd("wl-copy --clear && cliphist wipe && rm -rf ~/.cache/cliphist/db")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Waybar
    --hl.exec_cmd("waybar")

    --Стиль курсора
    hl.exec_cmd('hyprctl setcursor "ArcMidnight-cursors" 24')
    
    --Noctalia
    hl.exec_cmd('noctalia')    

    -- main
    hl.exec_cmd("firefox",  { workspace = "1 silent" })
    hl.exec_cmd("code",     { workspace = "2 silent" })
    hl.exec_cmd("Telegram", { workspace = "3 silent" })
    hl.exec_cmd("obsidian", { workspace = "4 silent" })

    -- opencode в отдельном терминале на 5-м рабочем столе
    hl.exec_cmd("kitty --class opencode -e opencode", { workspace = "5 silent" })
end)

-----------------------------
-- Раскладка клавиатуры    --
-----------------------------

hl.config({
    input = {
        kb_layout  = "us, ru",
        kb_options = "grp:alt_shift_toggle",
    },
})

-----------
-- Прочее --
-----------

hl.config({
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
    },
})

-- Визуал окон
hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 8,

        border_size = 3,

        col = {
            active_border   = {colors = {"rgb(15, 102, 245)", "rgb(136, 57, 239)", "rgb(223, 142, 29)"}},
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 0,
        rounding_power = 1.0,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

------------------------------
-- Правила появления окон   --
------------------------------

-- Picture-in-Picture
hl.window_rule({
    name  = "firefox-pip",
    match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" },
    float = true,
    pin   = true,
    move  = "monitor_w-window_w-10 55",
    size  = "525 300",
})

-- Telegram (просмотр медиа)
hl.window_rule({
    name       = "telegram-media",
    match      = { class = "^(org.telegram.desktop)$", title = "^(Media viewer)" },
    float      = true,
    fullscreen = true,
})

-- thunar
hl.window_rule({
    name   = "dolphin",
    match  = { class = "^(org.kde.dolphin)$" },
    float  = true,
    center = true,
    size = "1150 625"
})

hl.window_rule({
    name   = "amnezia-float",
    match  = { class = "^(AmneziaVPN)$" },
    float  = true,
    center = true,
})

-- xdg-desktop-portal-gtk
hl.window_rule({
    name   = "portal-gtk-float",
    match  = { class = "^(xdg-desktop-portal-gtk)$" },
    float  = true,
    center = true,
    size   = "1250 800",
})
