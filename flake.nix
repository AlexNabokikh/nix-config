{
  description = "NixOS and nix-darwin configs for my machines";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      nix-darwin,
      ...
    }:
    {
      nixosConfigurations = {
        energy = nixpkgs.lib.nixosSystem {
          modules = [
            home-manager.nixosModules.home-manager
            ./modules/nixos/base.nix
            ./hosts/energy
          ];
        };

        xps = nixpkgs.lib.nixosSystem {
          modules = [
            home-manager.nixosModules.home-manager
            ./modules/nixos/base.nix
            ./hosts/xps
          ];
        };
      };

      darwinConfigurations = {
        "PL-OLX-KCGXHGK3PY" = nix-darwin.lib.darwinSystem {
          modules = [
            home-manager.darwinModules.home-manager
            ./modules/darwin/base.nix
            ./hosts/work-mac
          ];
        };
      };

      formatter = {
        x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
        aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-tree;
      };
    };
}
