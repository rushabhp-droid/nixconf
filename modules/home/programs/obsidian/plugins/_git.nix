{pkgs, ...}: {
  programs.obsidian.defaultSettings.communityPlugins = [
    (pkgs.callPackage ../../../../../packages/obsidian-git {})
  ];
}
