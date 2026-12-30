_: let
  dnsServers = [
    "9.9.9.9#dns.quad9.net"
    "1.1.1.1#one.one.one.one"
  ];
in {
  flake.nixosModules.core = _: {
    networking = {
      nameservers = dnsServers;

      networkmanager = {
        enable = true;
        wifi = {
          macAddress = "random";
        };
      };
    };

    services.resolved = {
      enable = true;
      settings.Resolve = {
        DNSSEC = "allow-downgrade";
        DNSOverTLS = "opportunistic";
        Domains = ["~."];
        FallbackDNS = dnsServers;
      };
    };

    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };
}
