_: {
  flake.modules.homeManager.obsidian = _: {
    programs.obsidian.defaultSettings.appearance = {
      showRibbon = false;
      theme = "system";
      enabledCssSnippets = ["noctalia"];
    };
  };
}
