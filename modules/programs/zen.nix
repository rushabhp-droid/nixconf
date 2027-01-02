{inputs, ...}: let
  mkExtensionSettings = builtins.mapAttrs (_: pluginId: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${pluginId}/latest.xpi";
    installation_mode = "force_installed";
  });
in {
  flake.modules.homeManager.programs = _: {
    imports = [
      inputs.zen-browser.homeModules.twilight
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.default.isDefault = true;
      policies.ExtensionSettings = mkExtensionSettings {
        "uBlock0@raymondhill.net" = "ublock-origin";
        "{74145f27-f039-47ce-a470-a662b129930a}" = "clearurls";
        "jid1-MnnxcxisBPnSXQ@jetpack" = "privacy-badger17";
        "enhancerforyoutube@maximerf.addons.mozilla.org" = "enhancer-for-youtube";
      };
    };
  };
}
