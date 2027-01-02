{inputs, ...}: {
  flake.modules.nixos.host-israel = _: {
    imports = [
      inputs.librepods-next.nixosModules.default
    ];

    services.librepods = {
      enable = true;
      installPackage = false;
      spoofAppleVendorId = true;
      enableBluetoothExperimental = true;
    };
  };

  flake.modules.homeManager.librepods = _: {
    imports = [
      inputs.librepods-next.homeManagerModules.default
    ];

    programs.librepods = {
      enable = true;
      autostart = true;
    };
  };
}
