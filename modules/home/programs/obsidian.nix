_: {
  flake.homeModules.obsidian = {pkgs, ...}: {
    programs.obsidian = {
      enable = true;

      vaults."Documents/Notes/Notes".enable = true;

      defaultSettings = {
        appearance = {
          showRibbon = false;
          theme = "system";
          enabledCssSnippets = [
            "noctalia"
          ];
        };

        communityPlugins = [
          (pkgs.callPackage ../../../packages/templater-obsidian {})
          (pkgs.callPackage ../../../packages/obsidian-git {})
        ];
      };
    };
  };
}
