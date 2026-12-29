{
  description = "anas's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    strata.url = "github:lgse/strata";

    obsidian-extensions = {
      url = "github:karaolidis/nix-obsidian-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    m3shapes = {
      url = "github:soramanew/m3shapes";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kiri = {
      url = "github:libracoder/kiri"; 
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    heronite = {
      url = "github:RafaelGoulartB/Heronite";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };



  

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      sops-nix,
      zen-browser,
      strata,
      m3shapes,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/nixos
          { nixpkgs.overlays = [ inputs.obsidian-extensions.overlays.default ]; }
          sops-nix.nixosModules.sops
          inputs.kiri.nixosModules.default
           {
             services.kiri = {
               enable = true;
               users = [ "anas" ];
             };
           }
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.anas = import ./modules/home/anas;
          }
        ];
      };
    };
}
