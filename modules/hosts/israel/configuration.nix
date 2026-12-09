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
      self.nixosModules.grub

      # Core
      self.nixosModules.core
      self.nixosModules.cachyos-kernel

      self.nixosModules.zram

      # Sound Server
      self.nixosModules.sound

      # Users
      self.nixosModules.home-manager
      self.nixosModules.users-rushabhp

      # Flatpak
      self.nixosModules.flatpak

      # Hardware
      self.nixosModules.intel
      self.nixosModules.bluetooth
      self.nixosModules.nvidia
      self.nixosModules.power
    ];

    networking = {
      hostName = "israel";
    };

    # BTRFS
    services = {
      btrfs.autoScrub = {
        enable = true;
        interval = "monthly";
        fileSystems = ["/"]; # Scrubs the entire underlying Btrfs filesystem, including all subvolumes
      };
      fstrim = {
        enable = true;
        interval = "weekly";
      };
    };

    # Timezone and Locale
    time.timeZone = "Asia/Kolkata";
    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };

    # Flatpak Packages
    services.flatpak.packages = [
      "com.spotify.Client"
    ];

    # TTY Settings
    console = {
      keyMap = "us";
      font = "ter-128n";
      packages = with pkgs; [terminus_font];
      earlySetup = true;
    };

    system.stateVersion = "26.11";
  };
}
