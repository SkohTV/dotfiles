{ lib, pkgs, ... }:
{

  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    useDefaultShell = true;
  };

  wsl.wslConf = {
    # https://github.com/anthropics/claude-code/issues/619#issuecomment-3619750059
    interop.appendWindowsPath = false;
  };

  services.tailscale.enable = true;

}
