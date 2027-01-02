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

    # NixOS only enables runtime PM for NVIDIA VGA/3D classes (0x030000/0x030200),
    # not the companion HD Audio function (0x040300) sharing the same PCIe slot.
    services.udev.extraRules = ''
      ACTION=="add|bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", TEST=="power/control", ATTR{power/control}="auto"
    '';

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
