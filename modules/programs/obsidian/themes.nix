{self, ...}: {
  flake.modules.homeManager.obsidian = {pkgs, ...}: {
    programs.obsidian.defaultSettings.themes = [
      (pkgs.callPackage (self + "/packages/obsidian/themes/flexoki") {})
    ];
  };
}
