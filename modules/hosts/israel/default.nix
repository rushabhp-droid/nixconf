{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.israel = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.israelDisk

      self.modules.nixos.home-manager
      self.modules.nixos.base
      self.modules.nixos.desktop
      self.modules.nixos.gaming
      self.modules.nixos.flatpak
      self.modules.nixos.host-israel
      self.modules.nixos.user-rushabhp

      {
        networking.hostName = "israel";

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

        system.stateVersion = "26.11";
      }
    ];
  };
}
