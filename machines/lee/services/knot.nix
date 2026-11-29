{ config, ... }:
{
  age.secrets.knot.file = ../../../secrets/knot.age;

  services.tangled.knot-rs = {
    enable = true;
    environmentFile = config.age.secrets.knot.path;
    settings = {
      server = {
        hostname = "knot.sdnts.dev";
        admins = [ "did:plc:6v4icmdlkxvoyza4lxcmssww" ];
      };
      atproto.plc_directory = "https://plc.directory";
      lfs.store_path = "/var/lib/knot/lfs";
      contact.email = "git@sdnts.dev";
    };
  };
}
