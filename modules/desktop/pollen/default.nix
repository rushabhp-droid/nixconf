{inputs, ...}: {
  flake.nixosModules.pollen = {
    lib,
    pkgs,
    utils,
    ...
  }: let
    packages = inputs.pollen.packages.${pkgs.stdenv.hostPlatform.system};
    pollenGreeter = packages.pollen-greeter.overrideAttrs (old: {
      mesonFlags =
        old.mesonFlags
        ++ [
          "-Dgreeter_init=custom"
          "-Dgreeter_umbriel=${lib.getExe packages.umbriel}"
          "-Dgreeter_user=greeter"
          "-Dgreeter_vt=1"
          "-Dgreeter_pam_service=pollen-login-greeter"
          "-Dgreeter_user_pam_service=pollen-login"
        ];
    });
  in {
    programs.umbriel = {
      enable = true;
      package = packages.umbriel;
      portalPackage = packages.xdg-desktop-portal-umbriel;
    };

    environment.systemPackages = [
      packages.pollen-session
      packages.pollen-desktop
      packages.pollen-settings
      pollenGreeter # Lock screen and login manager
      packages.luciole
      packages.pollen-calc
      pkgs.kitty # Terminal opened by Super + Return
    ];

    environment.pathsToLink = ["/share/wayland-sessions"];

    services.displayManager = {
      enable = true;
      sessionPackages = [packages.pollen-session];
    };
    systemd.packages = [packages.pollen-session];

    xdg.portal.configPackages = [packages.pollen-session];
    xdg.portal.extraPortals = [
      packages.pollen-desktop
      packages.luciole
    ];

    services.gvfs.enable = true; # Network folders and phones in Luciole
    services.udisks2.enable = true; # USB drives in Luciole
    services.gnome.gnome-keyring.enable = true;
    services.accounts-daemon.enable = true; # Profile pictures in Pollen Greeter
    services.dbus.packages = [pollenGreeter];
    security.polkit.enable = true;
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

    # Dedicated unprivileged account for pollen-login
    users.users.greeter = {
      isSystemUser = true;
      group = "greeter";
      home = "/var/lib/greeter";
      createHome = true;
      homeMode = "0700";
    };
    users.groups.greeter = {};

    security.pam.services.pollen-login = {
      useDefaultRules = false;
      rules = {
        auth = utils.pam.autoOrderRules [
          {
            name = "login";
            control = "substack";
            modulePath = "login";
          }
        ];
        account = utils.pam.autoOrderRules [
          {
            name = "login";
            control = "include";
            modulePath = "login";
          }
        ];
        password = utils.pam.autoOrderRules [
          {
            name = "login";
            control = "substack";
            modulePath = "login";
          }
        ];
        session = utils.pam.autoOrderRules [
          {
            name = "login";
            control = "include";
            modulePath = "login";
          }
        ];
      };
    };

    security.pam.services.pollen-login-greeter = {
      allowNullPassword = true;
      startSession = true;
      setLoginUid = true;
    };

    systemd.services."autovt@tty1".enable = false;
    systemd.defaultUnit = "graphical.target";

    systemd.services.pollen-login = {
      description = "Pollen login screen";
      aliases = ["display-manager.service"];
      wantedBy = ["graphical.target"];
      restartIfChanged = false;

      unitConfig = {
        After = [
          "systemd-user-sessions.service"
          "plymouth-quit-wait.service"
          "getty@tty1.service"
          "kmsconvt@tty1.service"
          "dbus.service"
        ];
        Requires = ["dbus.service"];
        Conflicts = [
          "getty@tty1.service"
          "kmsconvt@tty1.service"
        ];
        StartLimitIntervalSec = 30;
        StartLimitBurst = 5;
      };

      serviceConfig = {
        ExecStart = "${pollenGreeter}/bin/pollen-login";
        KillMode = "mixed";
        TimeoutStopSec = "15s";
        Restart = "always";
        RestartSec = 1;
      };
    };
  };
}
