{ pkgs, ... }:
{
  fonts = {
    fontconfig.enable = true;

    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.monaspace
      noto-fonts-cjk-sans # Chinese / japanese for chrome
    ];
  };
}
