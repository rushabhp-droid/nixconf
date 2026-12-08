{inputs, ...}: {
  imports = [inputs.treefmt-nix.flakeModule];

  perSystem.treefmt = {
    projectRootFile = "flake.nix";
    programs = {
      # Nix
      alejandra.enable = true;
      statix.enable = true;
      deadnix.enable = true;

      prettier.enable = true;
    };
  };
}
