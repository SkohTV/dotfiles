{ lib, pkgs, ... }:
{

  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    useDefaultShell = true;
  };

}
