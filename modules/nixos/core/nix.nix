_: {
  flake.nixosModules.core = _: {
    nixpkgs.config.allowUnfree = true;
    nix = {
      gc.automatic = false;
      optimise = {
        automatic = true;
        dates = ["03:45"];
      };

      settings = {
        auto-optimise-store = true;
        max-jobs = "auto";

        trusted-users = [
          "root"
          "@wheel"
        ];

        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };
    };

    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep-since 4d --keep 3";
      };
    };
  };
}
