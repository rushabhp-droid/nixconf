{self, ...}: {
  flake.modules.homeManager.obsidian = {pkgs, ...}: {
    programs.obsidian.defaultSettings.communityPlugins = [
      (pkgs.callPackage (self + "/packages/obsidian/plugins/style-manager") {})
    ];
  };
}
