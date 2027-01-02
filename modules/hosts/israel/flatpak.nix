_: {
  flake.modules.nixos.host-israel = _: {
    services.flatpak.packages = [
      "de.wwwtech.gitte"
    ];
  };
}
