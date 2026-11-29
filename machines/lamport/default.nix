{ ... }:
{
  imports = [
    ../../lib
    ../../lib/nixos.nix

    ./hardware-configuration.nix
    ./configuration.nix

    ./services/grafana.nix
    ./services/caddy.nix
    ./services/prometheus.nix
  ];

  infra.roles = [ "server" ];
  infra.home = "copy";
}
