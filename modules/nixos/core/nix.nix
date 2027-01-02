_: {
  flake.nixosModules.core = _: {
    nixpkgs.config.allowUnfree = true;
    nix = {
      optimise.automatic = true;

      settings = {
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
          "https://kryptoaries.cachix.org"
        ];
        extra-trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "kryptoaries.cachix.org-1:PwznV/t/x6x6DSrO/AgobYPrCmvCF78uPR3Cg7jZ3j0="
        ];
      };
    };

    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        extraArgs = "--keep-since 4d --keep 3";
      };
    };
  };
}
