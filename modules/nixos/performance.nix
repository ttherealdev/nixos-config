{ config, ... }:

{
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.amd.updateMicrocode = config.hardware.enableRedistributableFirmware;

  zramSwap.enable = true;

  services.power-profiles-daemon.enable = true;

  programs.gpu-screen-recorder.enable = true;
}
