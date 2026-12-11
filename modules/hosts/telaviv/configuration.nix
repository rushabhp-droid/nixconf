{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.telavivConfig = {pkgs, ...}: {
    imports = [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.telavivDisk

      # Boot Loader
      self.nixosModules.limine

      # Core
      self.nixosModules.core
      self.nixosModules.cachyos-kernel

      # Sound Server
      self.nixosModules.sound

      # Users
      self.nixosModules.home-manager
      self.nixosModules.users-rushabhp

      # Desktop
      self.nixosModules.hyprland

      # Hardware
      self.nixosModules.bluetooth
      self.nixosModules.power
    ];

    networking = {
      hostName = "telaviv";
    };

    # Timezone
    time.timeZone = "Asia/Kolkata";

    # TTY Settings
    console = {
      font = "ter-128n";
      packages = with pkgs; [terminus_font];
      earlySetup = true;
    };

    system.stateVersion = "26.11";
  };
}
