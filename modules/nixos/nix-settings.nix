{ ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # ready-made builds of Strata's releases, so they don't compile here
  nix.settings.extra-substituters = [ "https://strata.cachix.org" ];
  nix.settings.extra-trusted-public-keys = [
    "strata.cachix.org-1:XQpDy5O4pFmh+obrlLbSOyYdUetActO5nHEb6RjitJk="
  ];

  nix.optimise.automatic = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--keep-since 7d --keep 3";
  };

  nixpkgs.config.allowUnfree = true;
}
