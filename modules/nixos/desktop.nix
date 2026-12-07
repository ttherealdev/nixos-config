{ config, pkgs, inputs, ... }:

let
  strata = inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  programs.hyprland.enable = true;

  programs.niri.enable = false;
  programs.niri.useNautilus = false;
  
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
  services.dbus.packages = [ strata.fileManagerService ];
  services.gvfs.enable = true;
  services.udisks2.enable = true;
}
