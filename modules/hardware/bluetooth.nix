_: {
  flake.modules.nixos.host-israel = _: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };
}
