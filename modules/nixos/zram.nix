_: {
  flake.nixosModules.zram = _: {
    zramSwap.enable = true;
  };
}
