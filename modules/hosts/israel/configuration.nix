{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.israelConfig = {pkgs, ...}: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.israelDisk

      # Boot Loader
      self.nixosModules.limine

      # Core
      self.nixosModules.core
      self.nixosModules.secrets
      self.nixosModules.cachyos-kernel

      self.nixosModules.zram

      # Sound Server
      self.nixosModules.sound

      # Users
      self.nixosModules.home-manager
      self.nixosModules.users-rushabhp

      # Flatpak
      self.nixosModules.flatpak

      # Desktop
      self.nixosModules.hyprland
      self.nixosModules.noctaliaGreeter

      # Hardware
      self.nixosModules.intel
      self.nixosModules.bluetooth
      self.nixosModules.nvidia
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

    # Timezone
    time.timeZone = "Asia/Kolkata";

    # Flatpak Packages
    services.flatpak.packages = [
      "com.spotify.Client"
    ];

    # TTY Settings
    console = {
      font = "ter-128n";
      packages = with pkgs; [terminus_font];
      earlySetup = true;
    };

    home-manager.sharedModules = [
      {
        wayland.windowManager.hyprland.settings.monitor = [
          {
            output = "eDP-2";
            mode = "1920x1080@144";
            position = "0x0";
            scale = 1.0;
          }
        ];
      }
    ];

    system.stateVersion = "26.11";
  };
}
