{ pkgs, ... }:
{
  programs = {
    hyprland = { enable = true; xwayland.enable = true; };
  };

  environment.systemPackages = (with pkgs; [
    ### Hypr
    hyprpaper # wallpaper
    hypridle # sleep
    hyprlock # lock
    hyprcursor # cursor
    hyprsunset # blue light
    hyprshutdown # shutdown/exit

    ### Tools
    wlogout # gui logout menu
    tofi # program launcher
    dunst # notification daemon
    imv # image viewer
    libnotify # send notifs
    acpi # get battery remaining

    grim # screenshot tool
    slurp # screenshot tool
    wl-clipboard # clipboard
    wl-clip-persist # clipboard

    ### Utils
    # xdg-desktop-portal
    # xdg-desktop-portal-wlr
    # xdg-desktop-portal-gtk

    ### Ags (bar)
    sassc # compile css 
    brightnessctl # change brightness
    cava # small bars for sound
    sysstat # show cpu %
    lm_sensors # show temp 
  ]);
}
