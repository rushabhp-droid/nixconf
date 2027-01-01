_: {
  flake.homeModules.obsidian = _: {
    imports = [
      ./_vaults.nix
      ./_appearance.nix
      ./_themes.nix
      ./_core-plugins.nix
      ./_scripts.nix
      ./plugins/_templater.nix
      ./plugins/_git.nix
      ./plugins/_style-manager.nix
    ];

    programs.obsidian.enable = true;
  };
}
