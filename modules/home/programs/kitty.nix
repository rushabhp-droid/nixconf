_: {
  flake.homeModules.kitty = _: {
    programs.kitty = {
      enable = true;
      font = {
        name = "JetBrainsMono Nerd Font";
        size = 14;
      };
      extraConfig = ''
        globinclude themes/noctalia.conf
      '';
    };
  };
}
