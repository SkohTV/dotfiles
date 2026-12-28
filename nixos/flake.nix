{ inputs = {

    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:nixos/nixos-hardware/master";
    nixos-wsl.url = "github:nix-community/nixos-wsl/main";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };


  outputs = {nixpkgs, home-manager, nixos-hardware, nixpkgs-unstable, nixos-wsl, ... }:
    let
      system = "x86_64-linux";
      specialArgs = {
        inherit system;
        unstable = nixpkgs-unstable.legacyPackages.${system};
      };

    in {

      nixosConfigurations = {
        "framework" = nixpkgs.lib.nixosSystem {
          specialArgs = specialArgs;
          modules = [
            nixos-hardware.nixosModules.framework-13-7040-amd
            ./config/configuration.framework.nix
          ];
        };

        "thinkpad" = nixpkgs.lib.nixosSystem {
          specialArgs = specialArgs; 
          modules = [
            nixos-wsl.nixosModules.default
            ./config/configuration.thinkpad.nix
          ];
        };
      };

      homeConfigurations = {
        skoh = home-manager.lib.homeManagerConfiguration {
            pkgs = nixpkgs.legacyPackages.${system};
            modules = [ ./config/home.framework.nix ];
          };

        nixos = home-manager.lib.homeManagerConfiguration {
            pkgs = nixpkgs.legacyPackages.${system};
            modules = [ ./config/home.thinkpad.nix ];
          };
      };

    };
}
