{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.power = _: {
    powerManagement = {
      enable = true;
    };

    services = {
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };
  };
}
