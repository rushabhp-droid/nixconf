_: {
  flake.nixosModules.limine = _: {
    boot.loader = {
      limine = {
        enable = true;
        efiSupport = true;
        secureBoot.enable = true;
        maxGenerations = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
