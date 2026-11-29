{ inputs, ... }:
{
  imports = [
    inputs.tangled.nixosModules.knot-rs
    inputs.tangled.nixosModules.spindle

    ../../lib
    ../../lib/nixos.nix

    ./services/knot.nix
    ./services/rsync.nix

    ./hardware-configuration.nix
    ./configuration.nix
  ];

  infra.roles = [ "server" ];
  infra.home = "copy";
}
