_: {
  flake.nixosModules.nvidia = _: {
    hardware.graphics.enable = true;
    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
      open = true;
      powerManagement = {
        enable = true;
        finegrained = true;
      };

      prime.offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };

    boot.kernelParams = [
      "lsm=landlock,lockdown,yama,integrity,apparmor,bpf"
    ];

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
