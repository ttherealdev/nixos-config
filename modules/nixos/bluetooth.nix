{ ... }:

{
  boot.extraModprobeConfig = "options btusb enable_autosuspend=0";
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General = {
      Experimental = true;
      FastConnectable = true;
    };
  };
}
