_: {
  flake.homeModules.hx = {pkgs, ...}: {
    programs.helix = {
      enable = true;
      extraPackages = [
        pkgs.nil
        pkgs.alejandra
      ];
      settings = {
        theme = "pollen-theme";
      };
      languages = {
        language = [
          {
            name = "nix";
            auto-format = true;
            formatter.command = "alejandra";
            language-servers = ["nil"];
          }
        ];
        language-server.nil.config.nil.formatting.command = ["alejandra"];
      };
    };
  };
}
