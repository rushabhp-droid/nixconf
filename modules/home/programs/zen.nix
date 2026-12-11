{inputs, ...}: {
  flake.homeModules.zen-browser = {pkgs, ...}: let
    inherit (inputs.firefox-addons.overlays.default pkgs pkgs) firefox-addons;
  in {
    imports = [
      inputs.zen-browser.homeModules.twilight
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.default = {
        isDefault = true;
        extensions.packages = with firefox-addons; [
          ublock-origin
          clearurls
          privacy-badger
          enhancer-for-youtube
        ];
      };
    };
  };
}
