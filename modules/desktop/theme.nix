_: let
  cursorTheme = "Bibata-Modern-Ice";
  cursorSize = 24;
  iconTheme = "Papirus-Dark";
in {
  flake.modules.homeManager.desktop = {pkgs, ...}: {
    home.pointerCursor = {
      enable = true;
      package = pkgs.bibata-cursors;
      name = cursorTheme;
      size = cursorSize;
      gtk.enable = true;
      x11.enable = true;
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
  };
}
