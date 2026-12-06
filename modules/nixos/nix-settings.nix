{ ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.optimise.automatic = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--keep-since 7d --keep 3";
  };

  nixpkgs.config.allowUnfree = true;
}
