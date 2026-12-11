_: {
  flake.nixosModules.core = _: {
    nixpkgs.config.allowUnfree = true;
    nix = {
      optimise = {
        automatic = true;
        dates = ["03:45"];
      };

      settings = {
        auto-optimise-store = true;

        trusted-users = [
          "root"
          "@wheel"
        ];

        experimental-features = [
          "nix-command"
          "flakes"
        ];

        extra-substituters = [
          "https://cache.lantian.pub/lantian"
          "https://hyprland.cachix.org"
          "https://kryptoaries.cachix.org"
          "https://noctalia.cachix.org"
        ];
        extra-trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "kryptoaries.cachix.org-1:PwznV/t/x6x6DSrO/AgobYPrCmvCF78uPR3Cg7jZ3j0="
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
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
