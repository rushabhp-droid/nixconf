{
  inputs,
  self,
  ...
}: {
  flake.nixosModules = {
    eac-update = {pkgs, ...}: {
      imports = [inputs.eac-nix.nixosModules.update];

      programs.eac-nix.update = {
        enable = true;
        flake = self.outPath;
        configuration = "nixos-eac";
      };

      environment.systemPackages = [pkgs.sbctl];
    };

    eac-gaming = {pkgs, ...}: {
      imports = [inputs.eac-nix.nixosModules.default];

      programs.eac-nix = {
        enable = true;
        nvidia.enable = true;
      };

      hardware.graphics.enable32Bit = true;
      nixpkgs.config.nvidia.acceptLicense = true;

      environment.systemPackages = [pkgs.sbctl];
    };
  };
}
