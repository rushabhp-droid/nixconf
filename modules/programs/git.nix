_: {
  flake.modules.homeManager.programs = _: {
    programs.gh = {
      enable = true;
      gitCredentialHelper = {
        enable = true;
      };
    };

    programs.git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
      };
    };
  };
}
