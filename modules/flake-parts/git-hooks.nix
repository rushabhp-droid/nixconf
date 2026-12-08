{inputs, ...}: {
  imports = [inputs.git-hooks.flakeModule];

  perSystem = {
    config,
    pkgs,
    ...
  }: {
    pre-commit.settings.hooks = {
      treefmt.enable = true;
    };

    devShells.default = pkgs.mkShell {
      packages = [config.treefmt.build.wrapper];
      shellHook = ''
        ${config.pre-commit.installationScript}
      '';
    };
  };
}
