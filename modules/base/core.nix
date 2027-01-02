_: {
  flake.modules.nixos.base = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      wget
      curl
      git
      vim
      pciutils
    ];

    services = {
      printing.enable = true;
      avahi = {
        enable = true;
        nssmdns4 = true;
      };
    };

    # Timezone
    time.timeZone = "Asia/Kolkata";

    # TTY Settings
    console = {
      font = "ter-128n";
      packages = [pkgs.terminus_font];
      earlySetup = true;
    };
  };
}
