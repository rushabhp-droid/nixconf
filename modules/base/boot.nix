_: {
  flake.modules.nixos.base = _: {
    boot.loader = {
      limine = {
        enable = true;
        maxGenerations = 10;
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
