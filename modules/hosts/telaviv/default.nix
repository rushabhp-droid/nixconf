{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.telaviv = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.telavivConfig
    ];
  };
}
