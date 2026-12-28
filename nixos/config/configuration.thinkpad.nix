{ system, ... }:

{

  # Imports
  imports = [

    # Packages
    ./modules/pkgs/cli.nix
    ./modules/pkgs/fonts.nix
    ./modules/pkgs/langs.nix
    ./modules/pkgs/neovim.nix

    # Other
    ./modules/etc.thinkpad.nix # All config stuff remaining
  ];

  wsl = {
    enable = true;
    defaultUser = "nixos";
  };


  # Enable experimental features (nix subcommands, flakes...)
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];


  # Packages config
  nixpkgs = {
    hostPlatform = system; 
    config = {
      allowUnfree = true;
    };
  };


  # Do not touch
  system.stateVersion = "26.11";
}
