{ lib, pkgs, ... }:
{

  users.users.nlt = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    useDefaultShell = true;
  };

}
