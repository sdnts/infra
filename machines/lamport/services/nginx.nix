{ config, ... }:

{
  age.secrets.nginx.file = ../../../secrets/nginx.age;

  services.prometheus.exporters.nginx = {
    enable = true;
    port = 9113;
  };

  services.nginx = {
    enable = true;
    clientMaxBodySize = "128m";

    # Routes for services that warrant a pretty URL (*.lab.sdnts.dev). These URLs are useful when sharing with non-
    # technical family members.
    # Tailscale policies are set up to allow any tailnet member access to these services, so administrative services
    # such as Prometheus etc. are excluded. Admin services are accessed over their *.panthera-flops.ts.net addresses.
    virtualHosts = {
      "sdnts.dev" = {
        serverAliases = [ "www.sdnts.dev" ];
        useACMEHost = "sdnts.dev";
        forceSSL = true;
        locations."/" = {
          proxyPass = "https://www.panthera-flops.ts.net";
          recommendedProxySettings = true;
          extraConfig = ''
            proxy_ssl_server_name on;
          '';
        };
      };
    };
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "acme@sdnts.dev";
    certs = {
      "sdnts.dev" = {
        domain = "sdnts.dev";
        extraDomainNames = [
          "*.sdnts.dev"
        ];
        group = "nginx";
        dnsProvider = "cloudflare";

        # Contains CLOUDFLARE_DNS_API_TOKEN=<token>
        # Needs Zone Edit permissions
        environmentFile = config.age.secrets.nginx.path;
      };
      "lab.sdnts.dev" = {
        domain = "lab.sdnts.dev";
        extraDomainNames = [
          "*.lab.sdnts.dev"
        ];
        group = "nginx";
        dnsProvider = "cloudflare";

        # Contains CLOUDFLARE_DNS_API_TOKEN=<token>
        # Needs Zone Edit permissions
        environmentFile = config.age.secrets.nginx.path;
      };
    };
  };
}
