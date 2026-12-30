_: {
  flake.nixosModules.limine = _: {
    boot.loader = {
      limine = {
        enable = true;
        maxGenerations = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
