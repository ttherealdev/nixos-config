{ config, pkgs, inputs, ... }:

let
  strata = inputs.strata.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  programs.hyprland.enable = true;

  programs.niri.enable = false;
  programs.niri.useNautilus = false;



  xdg.mime.addedAssociations = {
    "application/pdf" = [ "zen-beta.desktop" ];
    "image/png"       = [ "zen-beta.desktop" ];
    "image/jpeg"      = [ "zen-beta.desktop" ];
    "image/webp"      = [ "zen-beta.desktop" ];
    "image/gif"       = [ "zen-beta.desktop" ];
    "image/svg+xml"   = [ "zen-beta.desktop" ];
  };
  xdg.portal = {
    enable = true;
    extraPortals = [ strata.fileChooserPortal ];
    config.hyprland = {
      default = [ "hyprland" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "strata" "gtk" ];
    };
  };
  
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
  # Kiri 
  # services.kiri.enable = true;
  
}
