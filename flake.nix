{
  description = "macOS configuration with nix-darwin and Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    let
      hostName = "PL-OLX-KCGXHGK3PY";
      system = "aarch64-darwin";

      mac = inputs.nix-darwin.lib.darwinSystem {
        modules = [
          inputs.home-manager.darwinModules.home-manager
          ./darwin
          {
            networking.hostName = hostName;
            nixpkgs.hostPlatform = system;
            system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
          }
        ];
      };
    in
    {
      darwinConfigurations.${hostName} = mac;
      packages.${system}.darwin-rebuild = inputs.nix-darwin.packages.${system}.darwin-rebuild;
      checks.${system}.darwin = mac.system;
      formatter.${system} = inputs.nixpkgs.legacyPackages.${system}.nixfmt-tree;
    };
}
