{ ... }:

{
  imports = [
    ./boot.nix
    ./networking.nix
    ./audio.nix
    ./desktop.nix
    ./users.nix
    ./nix-settings.nix
    ./performance.nix
    ./secrets.nix
    ./packages.nix
    ./najm-shell.nix
    ./gaming.nix
    ./printing.nix
    ./bluetooth.nix
  ];
}
