_: {
  flake.nixosModules.power = _: {
    services = {
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };
  };
}
