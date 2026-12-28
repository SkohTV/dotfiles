{ ... }:

{

  # Imports
  imports = [

    # Hardware
    ./modules/hardware/hardware-configuration.framework.nix # hardware config
    ./modules/hardware/fingerprint.nix # fingerprint config

    # User made
    ./modules/user/obsidian-daily-commit.nix # Daily obsidian github commit

    # Packages
    ./modules/pkgs/cli.nix
    ./modules/pkgs/fonts.nix
    ./modules/pkgs/graphical.nix
    ./modules/pkgs/langs.nix
    ./modules/pkgs/neovim.nix
    ./modules/pkgs/wm.nix

    # Other
    ./modules/etc.framework.nix # All config stuff remaining
  ];


  # Enable experimental features (nix subcommands, flakes...)
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];


  # Packages config
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = ["electron-25.9.0" "nix-2.16.2"];
  };


  # Do not touch
  system.stateVersion = "24.11";
}
