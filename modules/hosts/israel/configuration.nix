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
      self.nixosModules.pollen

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
        tomlFormat = pkgs.formats.toml {};
      in {
        xdg.configFile."umbriel/host.toml".source = tomlFormat.generate "umbriel-host.toml" {
          output."eDP-1" = {
            mode = "1920x1080@144";
            position = [0 0];
            scale = 1.0;
          };
        };
      })
    ];

    system.stateVersion = "26.11";
  };
}
