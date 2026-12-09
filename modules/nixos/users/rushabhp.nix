{self, ...}: {
  flake.nixosModules.users-rushabhp = _: {
    users.users.rushabhp = {
      description = "Rushabh Patil";
      isNormalUser = true;
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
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
