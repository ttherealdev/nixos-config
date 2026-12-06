{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [ pkgs.hplip ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  hardware.printers = {
    ensurePrinters = [
      {
        name = "HP_LaserJet_M125";
        description = "HP LaserJet Pro MFP M125";
        location = "USB";
        deviceUri = "hp:/usb/HP_LaserJet_Pro_MFP_M125a?serial=CNB6J17LMX";
        model = "HP/hp-laserjet_pro_mfp_m125a.ppd.gz";
        ppdOptions.PageSize = "A4";
      }
    ];
    ensureDefaultPrinter = "HP_LaserJet_M125";
  };

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.hplip ];
  };

  environment.systemPackages = with pkgs; [
    simple-scan
  ];
}
