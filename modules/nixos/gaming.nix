{inputs, ...}: {
  flake.nixosModules.gaming = {pkgs, ...}: {
    nixpkgs.overlays = [
      inputs.horizon.overlays.default
    ];

    # Raise vm.max_map_count for memory-heavy Proton/Wine games (SteamOS/CachyOS value)
    boot.kernel.sysctl."vm.max_map_count" = 2147483642;

    programs = {
      steam = {
        enable = true;
        protontricks.enable = true;
        gamescopeSession.enable = true;
        remotePlay.openFirewall = true;
        localNetworkGameTransfers.openFirewall = true;
        extraCompatPackages = [pkgs.proton-ge-bin];
      };

      gamescope = {
        enable = true;
        capSysNice = true;
      };

      gamemode = {
        enable = true;
        settings.general.renice = 10;
      };
    };

    environment.systemPackages = [
      # Launchers
      pkgs.heroic
      pkgs.lutris
      pkgs.faugus-launcher
      pkgs.umu-launcher

      ## Minecraft Launchers
      pkgs.horizon-launcher
      pkgs.horizon-client

      pkgs.prismlauncher

      # Monitoring & overlay
      pkgs.mangohud
      pkgs.goverlay

      # Wine & compatibility tools
      pkgs.wineWow64Packages.stagingFull
      pkgs.winetricks
      pkgs.vulkan-tools
    ];

    # Fonts expected by Windows/Wine/Proton and CJK games
    fonts.packages = [
      pkgs.liberation_ttf
      pkgs.wqy_zenhei
    ];
  };
}
