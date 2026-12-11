_: {
  flake.nixosModules.core = _: {
    networking = {
      nameservers = [
        "9.9.9.9#dns.quad9.net"
        "1.1.1.1#one.one.one.one"
      ];

      networkmanager = {
        enable = true;
        dns = "systemd-resolved";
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
        FallbackDNS = [
          "9.9.9.9#dns.quad9.net"
          "1.1.1.1#one.one.one.one"
        ];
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
