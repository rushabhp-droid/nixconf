{
  inputs,
  lib,
  ...
}: {
  perSystem = {
    pkgs,
    system,
    ...
  }: {
    packages = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux (let
      horizon-launcher-bin = pkgs.stdenvNoCC.mkDerivation {
        pname = "horizon-launcher-bin";
        version = "0.2.109";
        src = pkgs.fetchurl {
          url = "https://github.com/horizon-rust/horizon/releases/download/launcher%400.2.109/horizon-launcher-linux-x86_64.tar.gz";
          hash = "sha256-3vH+vY8aMPEI2BrjIbm2h9SXEVBInMm0q4//QxfYsUU=";
        };
        sourceRoot = ".";
        installPhase = ''
          install -Dm755 horizon-launcher $out/bin/horizon-launcher
        '';
      };
    in {
      horizon-launcher = inputs.horizon.packages.${system}.horizon-launcher.override {
        runScript = "${horizon-launcher-bin}/bin/horizon-launcher";
      };
    });
  };
}
