{ config, pkgs, ... }:

{
  programs.hyprland.enable = true;
  programs.niri.enable = false;

  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd start-hyprland --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
        user = "greeter";
      };
    };
  };

  services.hardware.openrgb.enable = true;

  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
