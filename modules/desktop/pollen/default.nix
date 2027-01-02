{inputs, ...}: {
  flake.nixosModules.pollen = {pkgs, ...}: let
    packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    imports = [
      inputs.pollen.nixosModules.pollen-login
    ];

    programs.umbriel = {
      enable = true;
      package = packages.umbriel;
      portalPackage = packages.xdg-desktop-portal-umbriel;
    };

    environment.systemPackages = [
      packages.pollen-session
      packages.pollen-desktop
      packages.pollen-settings
      packages.luciole
      packages.pollen-calc
      pkgs.kitty # Terminal opened by Super + Return
      pkgs.gpu-screen-recorder # Screen recording and replay
      pkgs.libheif # HEIF/AVIF CLI tools
      pkgs.libheif.out # HEIF/AVIF thumbnailer entry for Luciole
    ];

    services.displayManager = {
      defaultSession = "pollen";
      sessionPackages = [packages.pollen-session];
      pollen-login = {
        enable = true;
        keyring = "gnome";
      };
    };
    systemd.packages = [packages.pollen-session];

    xdg.portal = {
      configPackages = [packages.pollen-session];
      extraPortals = [
        packages.pollen-desktop
        packages.luciole
        pkgs.xdg-desktop-portal-gtk
      ];
    };

    services.gvfs.enable = true; # Network folders and phones in Luciole
    services.udisks2.enable = true; # USB drives in Luciole
    services.gnome.gnome-keyring.enable = true;
    services.accounts-daemon.enable = true; # Profile pictures in Pollen Greeter
    hardware.i2c.enable = true;

    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
    ];

    programs.gnupg.agent = {
      enable = true;
      pinentryPackage = packages.pinentry-pollen;
    };
  };
}
