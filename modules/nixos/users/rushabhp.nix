{self, ...}: {
  flake.nixosModules.users-rushabhp = {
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

    home-manager.users.rushabhp = self.homeModules.users-rushabhp;
  };

  flake.homeModules.users-rushabhp = _: let
    _user = "Rushabh Patil";
    _email = "rushabhpatil3407@gmail.com";
  in {
    imports = [
      self.homeModules.git
      self.homeModules.hx
      self.homeModules.kitty
      self.homeModules.zsh
      self.homeModules.zen-browser
      self.homeModules.hyprland
      self.homeModules.noctalia
      self.homeModules.theme

      self.homeModules.spotify

      self.homeModules.llms
      self.homeModules.librepods
      self.homeModules.obsidian
      self.homeModules.direnv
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
