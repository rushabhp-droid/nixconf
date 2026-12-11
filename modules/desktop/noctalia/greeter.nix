{ inputs, ... }: {
  flake.nixosModules.noctaliaGreeter = { pkgs, ... }: {
    imports = [ inputs.noctalia-greeter.nixosModules.default ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordless-sync-users = [ "rushabhp" ];

      settings = {
        appearance = {
          scheme = "Synced";
          theme_mode = "dark";
        };
        keyboard.layout = "us";
        cursor = {
          theme = "Bibata-Modern-Ice";
          size = 24;
          path = pkgs.bibata-cursors;
        };
      };
    };
  };
}
