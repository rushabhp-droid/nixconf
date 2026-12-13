{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.israel = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.israelConfig
    ];
  };
}
