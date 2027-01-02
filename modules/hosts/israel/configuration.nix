{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.israelConfig = _: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.israelDisk

      # Boot Loader
      self.nixosModules.limine

      # Core
      self.nixosModules.core
      self.nixosModules.sops
      self.nixosModules.cachyos-kernel

      self.nixosModules.zram

      # Sound Server
      self.nixosModules.sound

      # Users
      self.nixosModules.home-manager
      self.nixosModules.users-rushabhp

      # Flatpak
      self.nixosModules.flatpak

      # Gaming
      self.nixosModules.gaming

      # Desktop
      self.nixosModules.hyprland

      # Hardware
      self.nixosModules.intel
      self.nixosModules.bluetooth
      self.nixosModules.librepods
      self.nixosModules.nvidia
      # self.nixosModules.power
      self.nixosModules.tlp
      self.nixosModules.arma-mouse
    ];

    networking = {
      hostName = "israel";
    };

    nix.settings = {
      max-jobs = 2;
      cores = 4;
    };

    # BTRFS
    services = {
      btrfs.autoScrub = {
        enable = true;
        fileSystems = ["/"]; # Scrubs the entire underlying Btrfs filesystem, including all subvolumes
      };
      fstrim.enable = true;
    };

    # Flatpak Packages
    services.flatpak.packages = [
      "de.wwwtech.gitte"
    ];

    home-manager.sharedModules = [
      ({pkgs, ...}: let
        hyprlandPkg = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
        hyprlandArr = pkgs.callPackage ../../../packages/hyprland-arr {
          hyprland = hyprlandPkg;
        };
      in {
        wayland.windowManager.hyprland.settings.monitor = [
          {
            output = "eDP-1";
            mode = "1920x1080@144";
            position = "0x0";
            scale = 1.0;
          }
        ];

        systemd.user.services.hyprland-arr = {
          Unit = {
            Description = "Switch eDP-1 refresh rate between 60Hz (BAT) and 144Hz (AC)";
            PartOf = ["graphical-session.target"];
            After = ["graphical-session.target"];
            ConditionEnvironment = "HYPRLAND_INSTANCE_SIGNATURE";
          };

          Service = {
            ExecStart = "${hyprlandArr}/bin/hyprland-arr";
            Restart = "on-failure";
            RestartSec = 2;
          };

          Install = {
            WantedBy = ["graphical-session.target"];
          };
        };
      })
    ];

    system.stateVersion = "26.11";
  };
}
