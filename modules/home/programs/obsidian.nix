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
          (pkgs.callPackage ../../../packages/obsidian-templater {})
          (pkgs.callPackage ../../../packages/obsidian-git {})
        ];
      };
    };
  };
}
