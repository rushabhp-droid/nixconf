_: {
  flake.nixosModules.core = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      wget
      git
      vim
      pciutils
    ];
  };
}
