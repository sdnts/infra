{ ... }:
{
  imports = [
    ../../lib
    ../../lib/nixos.nix

    ./services/rsync.nix

    ./hardware-configuration.nix
    ./configuration.nix
  ];

  infra.roles = [ "server" ];
  infra.home = "copy";
}
