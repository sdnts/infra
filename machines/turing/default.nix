{ inputs, ... }:
{
  imports = [
    inputs.copyparty.nixosModules.default

    ../../lib
    ../../lib/nixos.nix

    ./hardware-configuration.nix
    ./configuration.nix

    ./services/copyparty.nix
    ./services/immich.nix
    ./services/jellyfin.nix
    ./services/mealie.nix
    ./services/zfs.nix
  ];

  nixpkgs.overlays = [ inputs.copyparty.overlays.default ];

  infra.roles = [ "server" ];
  infra.home = "copy";
}
