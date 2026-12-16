{ inputs, pkgs, ... }:

{
  imports = [
    inputs.heronite.nixosModules.default
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.gamemode.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.heronite = {
    enable = true;
    enableNixLd = true;
    extraPackages = with pkgs; [
      gamescope
      mangohud
      gamemode
    ];
  };

  environment.systemPackages = with pkgs; [
    heroic
  ];
}
