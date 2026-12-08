_: {
  flake.nixosModules.grub = _: {
    boot.loader = {
      grub = {
        enable = true;
        device = "nodev"; # "nodev" is used for UEFI
        efiSupport = true;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
