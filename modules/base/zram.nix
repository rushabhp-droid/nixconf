_: {
  flake.modules.nixos.base = _: {
    zramSwap.enable = true;
  };
}
