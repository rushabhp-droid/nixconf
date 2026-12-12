{
  inputs,
  self,
  ...
}: {
  flake.nixosModules = {
    israelCommon = _: {
      imports = [
        inputs.disko.nixosModules.disko
        self.diskoConfigurations.israelDisk

        # Core
        self.nixosModules.core
        self.nixosModules.secrets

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
        self.nixosModules.noctaliaGreeter

        # Hardware
        self.nixosModules.intel
        self.nixosModules.bluetooth
        self.nixosModules.power
        self.nixosModules.arma-mouse
      ];

      networking = {
        hostName = "israel";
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
        "com.spotify.Client"
      ];

      home-manager.sharedModules = [
        {
          wayland.windowManager.hyprland.settings.monitor = [
            {
              output = "eDP-1";
              mode = "1920x1080@144";
              position = "0x0";
              scale = 1.0;
            }
          ];
        }
      ];

      system.stateVersion = "26.11";
    };

    israelConfig = _: {
      imports = [
        self.nixosModules.israelCommon
        self.nixosModules.limine
        self.nixosModules.cachyos-kernel
        self.nixosModules.nvidia
        self.nixosModules.eac-update
      ];
    };

    israelEacConfig = _: {
      imports = [
        self.nixosModules.israelCommon
        self.nixosModules.eac-gaming
      ];
    };
  };
}
