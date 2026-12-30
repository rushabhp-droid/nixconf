{inputs, ...}: {
  flake.homeModules.librepods = _: {
    imports = [
      inputs.librepods-next.homeManagerModules.default
    ];

    programs.librepods = {
      enable = true;
    };
  };
}
