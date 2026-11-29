{ ... }:
{
  services.prometheus = {
    enable = true;
    listenAddress = "127.0.0.1";
    port = 9090;

    globalConfig = {
      scrape_interval = "1m";
    };

    scrapeConfigs = [
      {
        job_name = "prometheus";
        static_configs = [ { targets = [ "localhost:9090" ]; } ];
      }

      {
        job_name = "machine";
        static_configs = [
          { targets = [ "lovelace:9100" ]; }
          { targets = [ "lamport:9100" ]; }
          { targets = [ "lee:9100" ]; }
          { targets = [ "turing:9100" ]; }
        ];
      }

      {
        job_name = "caddy";
        static_configs = [
          { targets = [ "localhost:9120" ]; }
        ];
      }
    ];
  };
}
