_: {
  flake.nixosModules.intel = {pkgs, ...}: {
    services = {
      thermald.enable = true;
      intel-lpmd.enable = true;
    };

    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };
  };
}
