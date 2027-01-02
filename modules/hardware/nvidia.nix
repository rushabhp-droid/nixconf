_: {
  flake.modules.nixos.host-israel = _: {
    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
      open = true;
      # Complementary with cardwired: eBPF LSM blocks stray wakeups so D3cold stays engaged
      powerManagement = {
        enable = true;
        finegrained = true;
      };

      prime.offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };

    services.cardwired = {
      enable = true;
      settings = {
        auto_apply_gpu_state = true;
        battery_auto_switch = true;
        external_display_auto_switch = true;
        experimental_nvidia_block = true;
      };
    };
  };
}
