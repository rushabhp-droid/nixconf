{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem.treefmt = {
    projectRootFile = "flake.nix";
    settings.global.excludes = [
      "secrets/**"
    ];
    programs = {
      # Nix
      alejandra.enable = true;
      statix.enable = true;
      deadnix.enable = true;

      prettier.enable = true;
    };
  };
}
