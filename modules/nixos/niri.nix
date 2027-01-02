{ config, pkgs, pkgs-unstable, inputs, ... }:

{

    # Window manager
    programs.niri.enable = true;

    # Login manager (replaces GDM). It also unlocks gnome-keyring at login.
    services.displayManager.ly = {
        enable = true;
        x11Support = false;
        settings = {
            animation = "colormix";
        };
    };

    networking.networkmanager.enable = true;
    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
    services.udisks2.enable = true; # USB drives
    services.gvfs.enable = true; # trash and network folders in Nautilus
    services.avahi.enable = true; # finds printers on the network

    environment.systemPackages = with pkgs; [
        noctalia
        xwayland-satellite
        phinger-cursors
        adwaita-icon-theme
        playerctl
        brightnessctl
        wl-clipboard

        nautilus
        loupe
        evince
        seahorse
        gnome-disk-utility
        remmina
    ];

    networking.networkmanager.plugins = [
        pkgs.networkmanager-sstp
        pkgs.networkmanager-openconnect
        pkgs.networkmanager-strongswan
        pkgs.networkmanager-l2tp
    ];

    nixpkgs.config.permittedInsecurePackages = [
        "NetworkManager-sstp-gnome-1.3.2"
    ];

    environment.variables.GTK_THEME = "Adwaita:dark";

}
