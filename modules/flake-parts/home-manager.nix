{inputs, ...}: {
  imports = [inputs.home-manager.flakeModules.home-manager];
  flake.nixosModules.home-manager = _: {
    imports = [inputs.home-manager.nixosModules.home-manager];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "bak";
    };
  };
}
