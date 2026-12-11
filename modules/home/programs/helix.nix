_: {
  flake.homeModules.hx = {pkgs, ...}: {
    home.packages = [
      pkgs.nil
      pkgs.alejandra
    ];

    programs.helix = {
      enable = true;
      extraPackages = [
        pkgs.nil
        pkgs.alejandra
      ];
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
