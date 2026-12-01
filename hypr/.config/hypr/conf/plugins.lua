if hl.plugin.hyprglass then
    local hg = hl.plugin.hyprglass

    hg.config({
        default_preset = "glass",

        layers = { enabled = true },
    })

    -- Layer surfaces: each call whitelists the namespace and configures it
    hg.layer("swaync")
    hg.layer("quickshell:bezel", { preset = "ui", mask_threshold = 0.3 })
    hg.layer("debug-panel", { exclude = true })
    hg.layer("waybar")
    hg.layer("fuzzel")
    hg.layer("rofi")

    -- Presets
    hg.preset("clear", {
        glass_opacity = 0.8,
        blur_strength = 1.5,
        dark = { brightness = 0.7 },
        light = { brightness = 1.2 },
    })

    hg.preset("glass", {
        blur_strength = 5,
        blur_iterations = 2,
        chromatic_aberration = 0.7,
        fresnel_strength = 0.5,
        refraction_strength = 0.8,
        specular_strength = 0.55,
        edge_thickness = 0.05,
        lens_distortion = 0.3,
        brightness = 1,
        contrast = 1.7,
        saturation = 1,
    })
end
