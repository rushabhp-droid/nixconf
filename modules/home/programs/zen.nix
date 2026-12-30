{inputs, ...}: {
  flake.nixosModules.zen-browser = _: {
    nixpkgs.overlays = [
      inputs.firefox-addons.overlays.default
    ];
  };

  flake.homeModules.zen-browser = {pkgs, ...}: {
    imports = [
      inputs.zen-browser.homeModules.twilight
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.default = {
        isDefault = true;
        extensions.packages = with pkgs.firefox-addons; [
          ublock-origin
          clearurls
          privacy-badger
          enhancer-for-youtube
        ];
      };
    };
  };
}
