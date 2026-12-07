_: {
  flake.nixosModules.core = _: {
    networking = {
      networkmanager = {
        enable = true;
      };
    };
  };
}
