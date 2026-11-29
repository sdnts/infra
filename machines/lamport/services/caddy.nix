{ config, ... }:

{
  services.caddy = {
    enable = true;
    globalConfig = ''
      metrics { per_host }
    '';

    # For Tailscale-internal services, I use service URLs (https://*.panthera-flops.ts.net).
    # Caddy only handles requests from the public Internet.
    virtualHosts = {
      "sdnts.dev" = {
        serverAliases = [ "www.sdnts.dev" ];
        useACMEHost = "sdnts.dev";
        extraConfig = ''
          reverse_proxy https://www.panthera-flops.ts.net
        '';
      };

      "knot.sdnts.dev" = {
        useACMEHost = "sdnts.dev";
        extraConfig = ''
          reverse_proxy https://knot.panthera-flops.ts.net
        '';
      };
      "spindle.sdnts.dev" = {
        useACMEHost = "sdnts.dev";
        extraConfig = ''
          reverse_proxy https://spindle.panthera-flops.ts.net
        '';
      };
    };
  };

  age.secrets.acme.file = ../../../secrets/acme.age;
  security.acme = {
    acceptTerms = true;
    defaults.email = "acme@sdnts.dev";
    certs = {
      "sdnts.dev" = {
        domain = "sdnts.dev";
        extraDomainNames = [
          "*.sdnts.dev"
        ];
        dnsProvider = "cloudflare";

        # Contains CLOUDFLARE_DNS_API_TOKEN=<token>
        # Needs Zone Edit permissions
        environmentFile = config.age.secrets.acme.path;
      };
      "lab.sdnts.dev" = {
        domain = "lab.sdnts.dev";
        extraDomainNames = [
          "*.lab.sdnts.dev"
        ];
        dnsProvider = "cloudflare";

        # Contains CLOUDFLARE_DNS_API_TOKEN=<token>
        # Needs Zone Edit permissions
        environmentFile = config.age.secrets.acme.path;
      };
    };
  };
}
