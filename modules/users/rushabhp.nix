{self, ...}: {
  flake.modules.nixos.user-rushabhp = {
    config,
    pkgs,
    ...
  }: {
    programs.zsh.enable = true;

    sops.secrets."rushabhp-password" = {
      neededForUsers = true;
    };

    users = {
      mutableUsers = false;

      users.rushabhp = {
        description = "Rushabh Patil";
        isNormalUser = true;
        shell = pkgs.zsh;
        hashedPasswordFile = config.sops.secrets."rushabhp-password".path;
        extraGroups = [
          "networkmanager"
          "wheel"
          "i2c"
        ];
      };
    };

    home-manager.users.rushabhp = self.modules.homeManager.user-rushabhp;
  };

  flake.modules.homeManager.user-rushabhp = _: let
    _user = "Rushabh Patil";
    _email = "rushabhpatil3407@gmail.com";
  in {
    imports = [
      self.modules.homeManager.desktop
      self.modules.homeManager.programs
      self.modules.homeManager.obsidian
      self.modules.homeManager.librepods
    ];

    home = {
      username = "rushabhp";
      homeDirectory = "/home/rushabhp";
      stateVersion = "26.11";
    };

    programs.home-manager.enable = true;

    programs = {
      git = {
        settings = {
          user = {
            name = _user;
            email = _email;
          };
        };
      };
    };
  };
}
