_: {
  flake.homeModules.kitty = _: {
    programs.kitty = {
      enable = true;
      font = {
        name = "JetBrainsMono Nerd Font";
        size = 14;
      };
      settings = {
        background_opacity = 0.85;
      };
      extraConfig = ''
        globinclude themes/pollen-theme.conf
      '';
    };
  };
}
