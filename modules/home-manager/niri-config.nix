{  pkgs, config, lib, ... }:


{
    xdg.configFile."noctalia/palettes/Modus.json".source = ./sources/noctalia-palettes/Modus.json;

    home.pointerCursor = {
        enable = true;
        package = pkgs.phinger-cursors;
        name = "phinger-cursors-light";
        size = 24;
        gtk.enable = true;
        x11.enable = true;
    };


    wayland.windowManager.niri = {
        enable = true;

        extraConfig = ''
            include optional=true "~/.config/niri/noctalia.kdl"
        '';

        systemd.enable = false;
        portalPackage = null;

        settings = {
            input = {
                keyboard = {
                    xkb.layout = "it";
                    numlock = { };
                };

                touchpad = {
                    tap = { };
                    dwt = { };
                    drag = true;
                    drag-lock = { };
                    natural-scroll = { };
                    accel-speed = 0.2;
                    accel-profile = "adaptive";
                    scroll-method = "two-finger";
                    disabled-on-external-mouse = { };
                };

                mouse = {
                    accel-speed = 0.2;
                    accel-profile = "adaptive";
                    left-handed = { };
                };

                # warp-mouse-to-focus = { };
                focus-follows-mouse._props.max-scroll-amount = "0%";
            };

            cursor = {
                xcursor-theme = "phinger-cursors-light";
                xcursor-size = 24;
            };

            layout = {
                gaps = 16;
                center-focused-column = "never"; # or "always", "on-overflow"

                # Cycled with Mod+R.
                preset-column-widths._children = [
                    { proportion = 0.33333; }
                    { proportion = 0.5; }
                    { proportion = 0.66667; }
                ];

                default-column-width.proportion = 0.5;

                focus-ring = {
                    width = 4;
                    active-color = "#2fafff";
                    inactive-color = "#535353";
                };

                # Remove "off" to enable; you'd then probably want focus-ring.off = { };
                border = {
                    off = { };
                    width = 4;
                    active-color = "#fec43f";
                    inactive-color = "#535353";
                    urgent-color = "#9d1f1f";
                };

                # Shadows are disabled until you uncomment "on".
                shadow = {
                    on = { };
                    softness = 30;
                    spread = 5;
                    offset._props = {
                        x = 0;
                        y = 5;
                    };
                    color = "#0007";
                };
            };

            spawn-at-startup = "noctalia";

            hotkey-overlay.skip-at-startup = { };
            # prefer-no-csd = { };

            screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

            # Top-level nodes that can appear more than once.
            _children = [
                {
                    output = {
                        _args = [ "eDP-1" ];
                        focus-at-startup = { };
                        mode = "2560x1600@165.00";
                        scale = 1.0;
                        transform = "normal";
                        position._props = {
                            x = 0;
                            y = 0;
                        };
                    };
                }

                # Work around WezTerm's initial configure bug.
                {
                    window-rule = {
                        match._props.app-id = "^org\\.wezfurlong\\.wezterm$";
                        default-column-width = { };
                    };
                }

                # Open the Firefox picture-in-picture player as floating.
                {
                    window-rule = {
                        match._props = {
                            app-id = "firefox$";
                            title = "^Picture-in-Picture$";
                        };
                        open-floating = true;
                    };
                }

                # Hide password managers from screen capture.
                # {
                #   window-rule._children = [
                #     { match._props.app-id = "^org\\.keepassxc\\.KeePassXC$"; }
                #     { match._props.app-id = "^org\\.gnome\\.World\\.Secrets$"; }
                #     { block-out-from = "screen-capture"; }
                #   ];
                # }

                # Rounded corners for all windows.
                {
                  window-rule = {
                    geometry-corner-radius = 12;
                    clip-to-geometry = true;
                    opacity = 1.0;
                    draw-border-with-background = false;
                  };
                }

                {
                    window-rule = {
                        match._props.app-id = "^(com\\.mitchellh\\.ghostty|kitty)$";
                        opacity = 1.0;
                        draw-border-with-background = false;
                        background-effect.blur = true;
                    };
                }
            ];

            binds = {
                "Mod+Shift+Slash".show-hotkey-overlay = { };

                # Noctalia
                "Mod+D".spawn = [ "noctalia" "msg" "panel-toggle" "launcher" ];
                "Super+Alt+L".spawn = [ "noctalia" "msg" "session" "lock" ];
                "Mod+S".spawn = [ "noctalia" "msg" "panel-toggle" "control-center" ];
                "Mod+Shift+S".spawn = [ "noctalia" "msg" "settings-toggle" ];

                # Applications
                "Mod+Return" = {
                    _props.hotkey-overlay-title = "Open a Terminal: ghostty";
                    spawn = "ghostty";
                };

                # Volume
                "XF86AudioRaiseVolume" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.02+ -l 1.0";
                };
                "XF86AudioLowerVolume" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.02-";
                };
                "XF86AudioMute" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
                };
                "XF86AudioMicMute" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
                };

                # Media
                "XF86AudioPlay" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "playerctl play-pause";
                };
                "XF86AudioPause" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "playerctl play-pause";
                };
                "XF86AudioStop" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "playerctl stop";
                };
                "XF86AudioPrev" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "playerctl previous";
                };
                "XF86AudioNext" = {
                    _props.allow-when-locked = true;
                    spawn-sh = "playerctl next";
                };

                # Brightness
                "XF86MonBrightnessUp" = {
                    _props.allow-when-locked = true;
                    spawn = [ "brightnessctl" "--class=backlight" "set" "+5%" ];
                };
                "XF86MonBrightnessDown" = {
                    _props.allow-when-locked = true;
                    spawn = [ "brightnessctl" "--class=backlight" "set" "5%-" ];
                };

                "Mod+O" = {
                    _props.repeat = false;
                    toggle-overview = { };
                };
                "Mod+Shift+Q" = {
                    _props.repeat = false;
                    close-window = { };
                };

                # Focus
                "Mod+Left".focus-column-left = { };
                "Mod+Down".focus-window-down = { };
                "Mod+Up".focus-window-up = { };
                "Mod+Right".focus-column-right = { };
                "Mod+H".focus-column-left = { };
                "Mod+J".focus-window-down = { };
                "Mod+K".focus-window-up = { };
                "Mod+L".focus-column-right = { };

                # Move
                "Mod+Shift+Left".move-column-left = { };
                "Mod+Shift+Down".move-window-down = { };
                "Mod+Shift+Up".move-window-up = { };
                "Mod+Shift+Right".move-column-right = { };
                "Mod+Shift+H".move-column-left = { };
                "Mod+Shift+J".move-window-down = { };
                "Mod+Shift+K".move-window-up = { };
                "Mod+Shift+L".move-column-right = { };

                # Focus monitors
                "Mod+Ctrl+Left".focus-monitor-left = { };
                "Mod+Ctrl+Down".focus-monitor-down = { };
                "Mod+Ctrl+Up".focus-monitor-up = { };
                "Mod+Ctrl+Right".focus-monitor-right = { };
                "Mod+Ctrl+H".focus-monitor-left = { };
                "Mod+Ctrl+J".focus-monitor-down = { };
                "Mod+Ctrl+K".focus-monitor-up = { };
                "Mod+Ctrl+L".focus-monitor-right = { };

                # Move to monitors
                "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = { };
                "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = { };
                "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = { };
                "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = { };
                "Mod+Shift+Ctrl+H".move-column-to-monitor-left = { };
                "Mod+Shift+Ctrl+J".move-column-to-monitor-down = { };
                "Mod+Shift+Ctrl+K".move-column-to-monitor-up = { };
                "Mod+Shift+Ctrl+L".move-column-to-monitor-right = { };

                # Mouse wheel (cooldown-ms limits how fast workspaces scroll by)
                "Mod+WheelScrollDown" = {
                    _props.cooldown-ms = 150;
                    focus-workspace-down = { };
                };
                "Mod+WheelScrollUp" = {
                    _props.cooldown-ms = 150;
                    focus-workspace-up = { };
                };
                "Mod+Ctrl+WheelScrollDown" = {
                    _props.cooldown-ms = 150;
                    move-column-to-workspace-down = { };
                };
                "Mod+Ctrl+WheelScrollUp" = {
                    _props.cooldown-ms = 150;
                    move-column-to-workspace-up = { };
                };

                "Mod+WheelScrollRight".focus-column-right = { };
                "Mod+WheelScrollLeft".focus-column-left = { };
                "Mod+Ctrl+WheelScrollRight".move-column-right = { };
                "Mod+Ctrl+WheelScrollLeft".move-column-left = { };

                # Shift + vertical scroll acts as horizontal scroll
                "Mod+Shift+WheelScrollDown".focus-column-right = { };
                "Mod+Shift+WheelScrollUp".focus-column-left = { };
                "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = { };
                "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = { };

                # Workspaces
                "Mod+1".focus-workspace = 1;
                "Mod+2".focus-workspace = 2;
                "Mod+3".focus-workspace = 3;
                "Mod+4".focus-workspace = 4;
                "Mod+5".focus-workspace = 5;
                "Mod+6".focus-workspace = 6;
                "Mod+7".focus-workspace = 7;
                "Mod+8".focus-workspace = 8;
                "Mod+9".focus-workspace = 9;
                "Mod+Shift+1".move-column-to-workspace = 1;
                "Mod+Shift+2".move-column-to-workspace = 2;
                "Mod+Shift+3".move-column-to-workspace = 3;
                "Mod+Shift+4".move-column-to-workspace = 4;
                "Mod+Shift+5".move-column-to-workspace = 5;
                "Mod+Shift+6".move-column-to-workspace = 6;
                "Mod+Shift+7".move-column-to-workspace = 7;
                "Mod+Shift+8".move-column-to-workspace = 8;
                "Mod+Shift+9".move-column-to-workspace = 9;
                "Mod+Tab".focus-workspace-previous = { };

                # Columns
                "Mod+BracketLeft".consume-or-expel-window-left = { };
                "Mod+BracketRight".consume-or-expel-window-right = { };
                "Mod+Comma".consume-window-into-column = { };
                "Mod+Period".expel-window-from-column = { };
                "Mod+W".toggle-column-tabbed-display = { };

                # Sizing
                "Mod+R".switch-preset-column-width = { };
                "Mod+Shift+R".switch-preset-window-height = { };
                "Mod+Ctrl+R".reset-window-height = { };
                "Mod+F".maximize-column = { };
                "Mod+Shift+F".fullscreen-window = { };
                "Mod+M".maximize-window-to-edges = { };
                "Mod+Ctrl+F".expand-column-to-available-width = { };
                "Mod+C".center-column = { };
                "Mod+Ctrl+C".center-visible-columns = { };
                "Mod+Minus".set-column-width = "-10%";
                "Mod+Equal".set-column-width = "+10%";
                "Mod+Shift+Minus".set-window-height = "-10%";
                "Mod+Shift+Equal".set-window-height = "+10%";

                # Floating
                "Mod+V".toggle-window-floating = { };
                "Mod+Shift+V".switch-focus-between-floating-and-tiling = { };

                # Screenshots
                "Print".screenshot = { };
                "Ctrl+Print".screenshot-screen = { };
                "Alt+Print".screenshot-window = { };

                # Session
                "Mod+Escape" = {
                    _props.allow-inhibiting = false;
                    toggle-keyboard-shortcuts-inhibit = { };
                };
                "Mod+Shift+E".quit = { };
                "Ctrl+Alt+Delete".quit = { };
                "Mod+Shift+P".power-off-monitors = { };
            };
        };
    };

    # dconf.settings."org/gnome/desktop/interface" = {
    #     color-scheme = "prefer-dark";
    #     cursor-theme = "phinger-cursors-light";
    #     cursor-size = 24;
    #     font-name = "Arimo Nerd Font 11";
    #     document-font-name = "Arimo Nerd Font 11";
    #     monospace-font-name = "Iosevka Nerd Font 11";
    # };
}
