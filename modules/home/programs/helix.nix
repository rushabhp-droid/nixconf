_: {
  flake.homeModules.hx = {pkgs, ...}: let
    nixTools = [
      pkgs.nil
      pkgs.alejandra
    ];
  in {
    home.packages = nixTools;

    programs.helix = {
      enable = true;
      extraPackages = nixTools;
      settings = {
        theme = "noctalia";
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
