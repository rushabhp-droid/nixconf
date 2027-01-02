{
  nixConfig = {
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

  inputs = {
    # Core inputs
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # Disk Configuration
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Project Formatter
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Pre-commit hooks
    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home-Manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Secrets management
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Declarative Flatpak
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak";
    };

    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
    };

    hyprland = {
      url = "github:hyprwm/Hyprland";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        # IMPORTANT: To ensure compatibility with the latest Firefox version, use nixpkgs-unstable.
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    armamouse = {
      url = "github:rushabhp-droid/ArmaMouse";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    librepods-next = {
      url = "github:rushabhp-droid/librepods-next";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llm-agents = {
      url = "github:numtide/llm-agents.nix";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
    };

    wallpapers = {
      url = "github:rushabhp-droid/Wallpapers";
      flake = false;
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree [./modules]);
}
