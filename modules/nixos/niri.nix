{ config, pkgs, pkgs-unstable, inputs, ... }:

{

    # services.desktopManager.gnome.enable = false;
    # services.displayManager.gdm.enable = false;

    programs.niri.enable = true;

    security.pam.services.greetd.enableGnomeKeyring = true;
    # services.displayManager.ly = {
    #     enable = true;
    #     x11Support = false;
    # };

    networking.networkmanager.enable = true;
    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
    services.udisks2.enable = true;
    services.gvfs.enable = true;

    environment.systemPackages = with pkgs; [
        noctalia xwayland-satellite nautilus
        phinger-cursors
    ];

}
