_: let
  cursorTheme = "Bibata-Modern-Ice";
  cursorSize = 24;
  iconTheme = "Papirus-Dark";
in {
  flake.homeModules.theme = {pkgs, ...}: {

    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = cursorTheme;
      size = cursorSize;
      gtk.enable = true;
      x11.enable = true;
      hyprcursor = {
        enable = true;
        size = cursorSize;
      };
    };

    gtk = {
      enable = true;
      iconTheme = {
        package = pkgs.papirus-icon-theme;
        name = iconTheme;
      };
    };

    dconf.settings."org/gnome/desktop/interface" = {
      icon-theme = iconTheme;
      cursor-theme = cursorTheme;
      cursor-size = cursorSize;
    };

    xdg.configFile."uwsm/env-hyprland".text = ''
      export XCURSOR_THEME=${cursorTheme}
      export XCURSOR_SIZE=${toString cursorSize}
      export HYPRCURSOR_THEME=${cursorTheme}
      export HYPRCURSOR_SIZE=${toString cursorSize}
    '';
  };
}
