{ ... }:

{
  boot.loader.efi = {
    canTouchEfiVariables = true;
    efiSysMountPoint = "/boot";
  };

  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    maxGenerations = 5;
    extraEntries = ''
      /Windows
        protocol: efi
        path: uuid(e6870b06-33d4-49f6-91d4-f54152b18533):/EFI/Microsoft/Boot/bootmgfw.efi
    '';
  };

  boot.supportedFilesystems = [ "ntfs" ];

  fileSystems."/mnt/myhdd" = {
    device = "/dev/disk/by-uuid/BABABE0DBABDC663";
    fsType = "ntfs3";
    options = [ "uid=1000" "nofail" ];
  };
}
