_: {
  flake.homeModules.hyprland = { ... }: {
    imports = [
      ./_animations.nix
      ./_general.nix
      ./_binds.nix
      ./_input.nix
      ./_misc.nix
      ./_rules.nix
    ];
  };
}
