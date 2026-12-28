{ config, ... }:

let
  dotfiles = "/home/nixos/dotfiles/";
  fullPath = path: config.lib.file.mkOutOfStoreSymlink path;

in {

  home.file = {
    ".bashrc".source = fullPath "${dotfiles}/config/.bashrc";

    ".config/btop".source = fullPath "${dotfiles}/config/btop";
    ".config/nvim".source = fullPath "${dotfiles}/config/nvim";
    ".config/opencode".source = fullPath "${dotfiles}/config/opencode";
    ".config/zellij".source = fullPath "${dotfiles}/config/zellij";

    ".config/starship.toml".source = fullPath "${dotfiles}/config/starship.toml";
  };

  home.username = "nixos";
  home.homeDirectory = "/home/nixos/";

  # Let home manager manage itself
  programs.home-manager.enable = true;
  home.enableNixpkgsReleaseCheck = false;
  home.stateVersion = "26.11";
}
