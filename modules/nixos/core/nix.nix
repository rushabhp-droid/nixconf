{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.core = _: {
    nixpkgs.config.allowUnfree = true;
    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
}
