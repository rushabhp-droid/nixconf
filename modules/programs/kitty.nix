_: {
  flake.modules.homeManager.programs = _: {
    programs.kitty = {
      enable = true;
      package = null; # NixOS already installs Kitty
      font = {
        name = "JetBrainsMono Nerd Font";
        size = 14;
      };
      settings = {
        background_opacity = 0.85;
      };
      extraConfig = ''
        globinclude themes/noctalia.conf
      '';
    };
  };
}
