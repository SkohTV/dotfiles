{ pkgs, unstable, ... }:
{
  programs = {
    obs-studio.enable = true;
  };

  environment.systemPackages = (with pkgs; [
    alacritty
    obsidian 
    parsec-bin
    brave
    discord
    vlc 
    element-desktop
    unstable.luciole
    zoom-us # Sadge af
    teams-for-linux # Sadge af
    jetbrains.idea # Sadge af
    angular-language-server
    postgres-language-server
    papirus-icon-theme

    kdePackages.okular
    qalculate-gtk
    onlyoffice-desktopeditors

    xdg-utils # For embedded file manager
  ]);
}
