{inputs, ...}: {
  flake.modules.homeManager.programs = {pkgs, ...}: let
    spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  in {
    imports = [inputs.spicetify-nix.homeManagerModules.default];

    programs.spicetify = {
      enable = true;
      enabledExtensions = with spicePkgs.extensions; [
        spicyLyrics
      ];
      enabledSnippets = with spicePkgs.snippets; [
        rotatingCoverart
        pointer
      ];
      theme =
        spicePkgs.themes.comfy
        // {
          injectThemeJs = false;
        };
      colorScheme = "Lunar";
    };
  };
}
