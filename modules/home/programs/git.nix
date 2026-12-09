_: {
  flake.homeModules.git = _: {
    programs.git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
      };
    };
  };
}
