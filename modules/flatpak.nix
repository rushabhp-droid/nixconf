{inputs, ...}: {
  flake.modules.nixos.flatpak = _: {
    imports = [inputs.nix-flatpak.nixosModules.nix-flatpak];

    services.flatpak = {
      enable = true;

      packages = [
        "com.github.tchx84.Flatseal"
      ];

      update.auto.enable = true;
    };

    xdg.portal.enable = true;
  };
}
