{inputs, ...}: {
  flake.nixosModules.librepods = _: {
    imports = [
      inputs.librepods-next.nixosModules.default
    ];

    services.librepods = {
      enable = true;
      spoofAppleVendorId = true;
      enableBluetoothExperimental = true;
    };
  };
}
