{ config, ... }:

let
  dotfiles = "/home/nlt/dev/repo/dotfiles/";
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

  home.username = "nlt";
  home.homeDirectory = "/home/nlt/";

  # Let home manager manage itself
  programs.home-manager.enable = true;
  home.enableNixpkgsReleaseCheck = false;
  # home.stateVersion = "24.11";
}
