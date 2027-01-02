{inputs, ...}: {
  flake.nixosModules.hyprland = {
    config,
    pkgs,
    ...
  }: let
    hyprPkgs = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      package = hyprPkgs.hyprland;
      portalPackage = hyprPkgs.xdg-desktop-portal-hyprland;
    };

    services.displayManager.defaultSession = "hyprland-uwsm";
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings.default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --asterisks --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
        user = "greeter";
      };
    };

    services.gnome.gnome-keyring.enable = true;
    services.gvfs.enable = true;
    hardware.i2c.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
    ];
  };

  flake.homeModules.hyprland = {pkgs, ...}: {
    home.packages = with pkgs; [
      nautilus
      playerctl
      wl-clipboard
      cliphist
      loupe
      celluloid
      file-roller
      unzip
      p7zip
      hyprpicker
      gnome-calculator
      papers
      adw-gtk3
      nwg-look
      qt6Packages.qt6ct
      ddcutil
      xdg-user-dirs
    ];

    qt = {
      enable = true;
      platformTheme.name = "qt6ct";
    };

    wayland.windowManager.hyprland = {
      enable = true;
      package = null;
      portalPackage = null;
      systemd.enable = false;
      extraConfig = ''
        local ok, noctalia = pcall(require, "noctalia")
        if ok then
          noctalia.apply_theme()
        end
      '';
    };
  };
}
