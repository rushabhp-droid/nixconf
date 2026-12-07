_: {
  flake.nixosModules.nvidia = _: {
    hardware.graphics.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      open = true;
      modesetting.enable = true;
      powerManagement = {
        enable = true;
        finegrained = true;
      };

      prime.offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };
  };
}
