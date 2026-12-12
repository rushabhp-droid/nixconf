{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations = {
    israel = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules.israelConfig
      ];
    };

    nixos-eac = inputs.nixpkgs.lib.nixosSystem {
      modules = [
        self.nixosModules.israelEacConfig
      ];
    };
  };
}
