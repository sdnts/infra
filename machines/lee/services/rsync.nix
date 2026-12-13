{ ... }: {
  users.groups.rsync = { };
  users.users.rsync = {
    isSystemUser = true;
    group = "rsync";
  };

  services.rsyncd = {
    enable = true;
    settings = {
      globalSection = {
        address = "127.0.0.1";
      };
      sections = {
        www = {
          path = "/var/www/www";
          "read only" = "no";
          uid = "rsync";
          gid = "rsync";
        };
      };
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/www/www 0755 rsync rsync -"
  ];
}
