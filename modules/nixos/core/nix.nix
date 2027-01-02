_: {
  flake.nixosModules.core = {config, ...}: {
    nixpkgs.config.allowUnfree = true;

    sops = {
      secrets."github-access" = {};

      templates."nix-access-tokens.conf" = {
        path = "/etc/nix/access-tokens.conf";
        owner = "root";
        group = "wheel";
        mode = "0440";
        content = ''
          access-tokens = github.com=${config.sops.placeholder."github-access"}
        '';
      };
    };

    nix = {
      optimise.automatic = true;

      extraOptions = ''
        !include ${config.sops.templates."nix-access-tokens.conf".path}
      '';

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
          "https://hyprland.cachix.org"
          "https://kryptoaries.cachix.org"
          "https://noctalia.cachix.org"
          "https://armamouse.cachix.org"
          "https://librepods.cachix.org"
          "https://cache.numtide.com"
        ];
        extra-trusted-public-keys = [
          "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ="
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "kryptoaries.cachix.org-1:PwznV/t/x6x6DSrO/AgobYPrCmvCF78uPR3Cg7jZ3j0="
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "armamouse.cachix.org-1:wzb44s6nQEhWMEj1xlMj1P2D8fqU6/LfET3Cy8Zg5l8="
          "librepods.cachix.org-1:2eOZiart+/IfMpayagdo3tylNTxqmb5qyxqDDALui2w="
          "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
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
