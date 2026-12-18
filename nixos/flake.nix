{ inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:nixos/nixos-hardware/master";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };


  outputs = {nixpkgs, home-manager, nixos-hardware, nixpkgs-unstable, ... }:
    let
      system = "x86_64-linux";

    in {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { unstable = nixpkgs-unstable.legacyPackages.${system}; };
        modules = [
          nixos-hardware.nixosModules.framework-13-7040-amd
          ./config/configuration.nix
        ];
      };

      homeConfigurations.skoh = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        modules = [
          ./config/home.nix
        ];
      };

    };

}
