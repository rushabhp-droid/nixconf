{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.grub = {...}: {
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
