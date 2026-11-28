hl.config({
    misc = {
        force_default_wallpaper = 0,  -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,
        font_family = "JetBrains Mono Nerd Font",
        focus_on_activate = true,
        exit_window_retains_fullscreen = false,
        initial_workspace_tracking = 1,
        vrr = 1,
    },
    render = {
        new_render_scheduling = false,
        direct_scanout = 1
    },
    group = {
        groupbar = {
            enabled = false,
        },
    },
})
