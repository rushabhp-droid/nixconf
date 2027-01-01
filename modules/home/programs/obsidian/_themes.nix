{pkgs, ...}: {
  programs.obsidian.defaultSettings.themes = [
    (pkgs.callPackage ../../../../packages/obsidian-flexoki {})
  ];
}
