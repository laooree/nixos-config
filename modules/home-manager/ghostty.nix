{
    pkgs,
    config,
    lib,
    ...
}:

{
    programs.ghostty = {
        enable = true;
        settings = {
            font-size = 16;
            font-family = "AdwaitaMono Nerd Font";
            font-feature = "-calt, -liga, -dlig";

            theme = "noctalia";

            window-decoration = "none";
            window-padding-y = "5";
            window-padding-x = "5";
            window-padding-color = "extend";

            shell-integration-features = "no-cursor";
            cursor-style = "block";

            title = "ghostty";

            background-opacity = 0.9;

            custom-shader = "shaders/cursor_warp.glsl";
            custom-shader-animation = "always";

        };
    };

    xdg.configFile."ghostty/shaders/cursor_warp.glsl".source = ./sources/ghostty/cursor_warp.glsl;
}
